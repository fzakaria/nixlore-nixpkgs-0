From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlschema: 4.1.0 -> 4.2.0
Date: Sun, 09 Nov 2025 08:41:07 +0000
Message-ID: <452743.c3507714069@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743#issuecomment-3507714069
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452743`
Commit: `d44056ae07c72ed1b68f3af1709d38193ea3de06`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- python312Packages.djangosaml2
- python312Packages.djangosaml2.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- python313Packages.djangosaml2
- python313Packages.djangosaml2.dist
- python313Packages.pysaml2
- python313Packages.pysaml2.dist

  :white_check_mark: 77 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- freecad
- glasgow
- glasgow.dist
- home-assistant-component-tests.fints
- pretix
- pretix-banktool
- pretix-banktool.dist
- pretix.dist
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.fints
- python312Packages.fints.dist
- python312Packages.ifcopenshell
- python312Packages.lib4sbom
- python312Packages.lib4sbom.dist
- python312Packages.lib4vex
- python312Packages.lib4vex.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.reqif
- python312Packages.reqif.dist
- python312Packages.sbom2dot
- python312Packages.sbom2dot.dist
- python312Packages.sbom4files
- python312Packages.sbom4files.dist
- python312Packages.sepaxml
- python312Packages.sepaxml.dist
- python312Packages.xmlschema
- python312Packages.xmlschema.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.ifcopenshell
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- python313Packages.sbom4files
- python313Packages.sbom4files.dist
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- saldo
- sbom4files
- sbom4files.dist
- sbom4python
- sbom4python.dist
- sby
- strictdoc
- strictdoc.dist
- tests.pkgs-lib

---

Error logs: `x86_64-linux`

python312Packages.pysaml2
<pre>FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metasp.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/metasp.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/metasp.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[pdp_meta.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/pdp_meta.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/pdp_meta.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[servera.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/servera.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/servera.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[sp.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/sp.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/sp.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[sp_slo_redirect.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/sp_slo_redirect.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/sp_slo_redirect.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[urn-mace-swami.se-swamid-test-1.0-metadata.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/urn-mace-swami.se-swamid-test-1.0-metadata.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/urn-mace-swami.se-swamid-test-1.0-metadata.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[uu.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/uu.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/uu.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[vo_metadata.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/vo_metadata.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/vo_metadata.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[attribute_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/attribute_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/attribute_response.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[okta_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/okta_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/okta_response.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[simplesamlphp_authnresponse.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/simplesamlphp_authnresponse.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/simplesamlphp_authnresponse.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml2_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml2_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml2_response.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_false_signed.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_false_signed.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_false_signed.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_hok.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_hok.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_hok.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_hok_invalid.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_hok_invalid.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_hok_invalid.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_signed.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_signed.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_signed.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_unsigned.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_unsigned.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_unsigned.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_partial_doc[encrypted_attribute_statement.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/encrypted_attribute_statement.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/encrypted_attribute_statement.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_eidas_saml_response_doc[eidas_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/eidas_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/eidas_response.xml&#x27;}
= 42 failed, 734 passed, 5 skipped, 5 deselected, 616 warnings in 643.50s (0:10:43) =</pre>

python313Packages.pysaml2
<pre>FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[metasp.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/metasp.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/metasp.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[pdp_meta.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/pdp_meta.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/pdp_meta.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[servera.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/servera.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/servera.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[sp.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/sp.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/sp.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[sp_slo_redirect.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/sp_slo_redirect.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/sp_slo_redirect.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[urn-mace-swami.se-swamid-test-1.0-metadata.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/urn-mace-swami.se-swamid-test-1.0-metadata.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/urn-mace-swami.se-swamid-test-1.0-metadata.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[uu.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/uu.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/uu.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_metadata_doc[vo_metadata.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/vo_metadata.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/vo_metadata.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[attribute_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/attribute_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/attribute_response.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[okta_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/okta_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/okta_response.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[simplesamlphp_authnresponse.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/simplesamlphp_authnresponse.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/simplesamlphp_authnresponse.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml2_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml2_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml2_response.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_false_signed.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_false_signed.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_false_signed.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_hok.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_hok.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_hok.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_hok_invalid.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_hok_invalid.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_hok_invalid.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_signed.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_signed.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_signed.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_response_doc[saml_unsigned.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/saml_unsigned.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/saml_unsigned.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_saml_partial_doc[encrypted_attribute_statement.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/encrypted_attribute_statement.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/encrypted_attribute_statement.xml&#x27;}
FAILED tests/test_schema_validator.py::test_valid_eidas_saml_response_doc[eidas_response.xml] - saml2.xml.schema.XMLSchemaError: {&#x27;doc&#x27;: &#x27;/build/source/tests/eidas_response.xml&#x27;, &#x27;error&#x27;: &#x27;block access to out of sandbox file file:///build/source/tests/eidas_response.xml&#x27;}
= 42 failed, 734 passed, 5 skipped, 5 deselected, 616 warnings in 174.26s (0:02:54) =</pre>
