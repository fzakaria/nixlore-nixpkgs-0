From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pysaml2
Date: Wed, 10 Dec 2025 11:39:27 +0000
Message-ID: <469563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469563
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add configuration for matrix-synapse

this has a dependency of pysaml2

rebuild

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/391w0nb2jfwdg657kwfk1x3fvsaf8x27-python3.13-pysaml2-7.5.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m35a2jcskrbdz0a4fcjmg3bzidzkh1hl-python3.13-pysaml2-7.5.4
         /nix/store/zm17fchnkg4myqz9fhmzf5xi7n61g7ya-python3.13-pysaml2-7.5.4-dist
       Last 25 log lines:
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metadata_cert.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/metadata_cert.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/metadata_cert.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metadata_example.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/metadata_example.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/metadata_example.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metadata_sp_1.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/metadata_sp_1.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/metadata_sp_1.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metadata_sp_1_no_encryption.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/metadata_sp_1_no_encryption.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/metadata_sp_1_no_encryption.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metadata_sp_2.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/metadata_sp_2.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/metadata_sp_2.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metasp.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/metasp.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/metasp.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[pdp_meta.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/pdp_meta.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/pdp_meta.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[servera.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/servera.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/servera.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[sp.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/sp.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/sp.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[sp_slo_redirect.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/sp_slo_redirect.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/sp_slo_redirect.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[urn-mace-swami.se-swamid-test-1.0-metadata.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/urn-mace-swami.se-swamid-test-1.0-metadata.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/urn-mace-swami.se-swamid-test-1.0-metadata.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[uu.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/uu.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/uu.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[vo_metadata.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/vo_metadata.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/vo_metadata.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[attribute_response.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/attribute_response.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/attribute_response.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[okta_response.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/okta_response.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/okta_response.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[simplesamlphp_authnresponse.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/simplesamlphp_authnresponse.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/simplesamlphp_authnresponse.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml2_response.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/saml2_response.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/saml2_response.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_false_signed.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/saml_false_signed.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/saml_false_signed.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_hok.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/saml_hok.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/saml_hok.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_hok_invalid.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/saml_hok_invalid.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/saml_hok_invalid.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_signed.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/saml_signed.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/saml_signed.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_unsigned.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/saml_unsigned.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/saml_unsigned.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_saml_partial_doc[encrypted_attribute_statement.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/encrypted_attribute_statement.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/encrypted_attribute_statement.xml'}
       > FAILED tests/test_schema_validator.py::test_valid_eidas_saml_response_doc[eidas_response.xml] - saml2.xml.schema.XMLSchemaError: {'doc': '/build/source/tests/eidas_response.xml', 'error': 'block access to out of sandbox file file:///build/source/tests/eidas_response.xml'}
       > = 42 failed, 734 passed, 5 skipped, 5 deselected, 35 warnings in 167.06s (0:02:47) =
       For full logs, run:
         nix log /nix/store/391w0nb2jfwdg657kwfk1x3fvsaf8x27-python3.13-pysaml2-7.5.4.drv
error: Cannot build '/nix/store/8zax663vi1imfzn6w4m32l87b3b79n7s-python3-3.13.9-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pkkv9x1rij8h704jivpd3y94ag1xsgv6-python3-3.13.9-env
error: Cannot build '/nix/store/dj9p4rwlbdjkdcv21zq3jqw7cabrw3v1-matrix-synapse-wrapped-1.143.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xgcrkzphvawbj5fy5pgd1fg2bhlq2051-matrix-synapse-wrapped-1.143.0
error: Cannot build '/nix/store/gw48xyi5kskd2gh5b4z35c2rysi5db4l-matrix-synapse-register_new_matrix_user.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f9sg9gl83h25f46ppz96rlrl6nwbhwka-matrix-synapse-register_new_matrix_user
error: Cannot build '/nix/store/5f5yj1faq3yv6ikl6an91z892m1d0a77-unit-matrix-synapse.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5gj79jxzswzfqd9vzlvnidh6h77myirp-unit-matrix-synapse.service
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250828.dfb2f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469563
