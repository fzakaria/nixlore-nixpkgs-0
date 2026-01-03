From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.untokenize: modernize
Date: Sat, 03 Jan 2026 02:24:30 +0000
Message-ID: <476395.c3706614920@nixpkgs.nixlore.dev>
In-Reply-To: <476395@nixpkgs.nixlore.dev>
References: <476395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476395#issuecomment-3706614920
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476395`
Commit: [`61a940745246ea68406877c8d60129148adf26c5`](https://github.com/NixOS/nixpkgs/commit/61a940745246ea68406877c8d60129148adf26c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61a940745246ea68406877c8d60129148adf26c5..pull/476395/head))
Merge: [`38c1573e1b2fd45497b29d5e5a0757e96c9e859e`](https://github.com/NixOS/nixpkgs/commit/38c1573e1b2fd45497b29d5e5a0757e96c9e859e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/20668819104

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.ifcopenshell
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- vunnel
- vunnel.dist

  :white_check_mark: 30 packages built:

- babeldoc
- babeldoc.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- maigret
- maigret.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.docformatter
- python313Packages.docformatter.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.ifcopenshell
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.untokenize
- python313Packages.untokenize.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.docformatter
- python314Packages.docformatter.dist
- python314Packages.untokenize
- python314Packages.untokenize.dist
- sasview
- sasview.dist

---

Error logs: `x86_64-linux`

python314Packages.xsdata
<pre>FAILED tests/integration/test_docstrings.py::test_generate_accessible_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_docstrings.py::test_generate_blank_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client_with_soap_fault - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_wsdl_codegen - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_primer.py::test_primer_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_series.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_stripe.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_type_mapping.py::TypeMappingTests::test_type_mapping - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_wrapper.py::test_xml_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_create - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read_with_wrong_value - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/xsd/test_annotation_base.py::AnnotationBaseTest::test_property_display_help - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_generate_with_configuration_file - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_init_config - AssertionError: XmlContextError(&#x27;Failed to detect the declared class for fi...
FAILED tests/test_cli.py::CliTests::test_init_config_when_file_exists - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_definitions - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
================= 154 failed, 920 passed, 1 skipped in 23.35s ==================</pre>

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.ifcopenshell
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- vunnel
- vunnel.dist

  :white_check_mark: 28 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- maigret
- maigret.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.docformatter
- python313Packages.docformatter.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.ifcopenshell
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.untokenize
- python313Packages.untokenize.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.docformatter
- python314Packages.docformatter.dist
- python314Packages.untokenize
- python314Packages.untokenize.dist
- sasview
- sasview.dist

---

Error logs: `aarch64-linux`

python314Packages.xsdata
<pre>FAILED tests/integration/test_docstrings.py::test_generate_accessible_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_docstrings.py::test_generate_blank_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client_with_soap_fault - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_wsdl_codegen - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_primer.py::test_primer_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_series.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_stripe.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_type_mapping.py::TypeMappingTests::test_type_mapping - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_wrapper.py::test_xml_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_create - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read_with_wrong_value - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/xsd/test_annotation_base.py::AnnotationBaseTest::test_property_display_help - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_generate_with_configuration_file - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_init_config - AssertionError: XmlContextError(&#x27;Failed to detect the declared class for fi...
FAILED tests/test_cli.py::CliTests::test_init_config_when_file_exists - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_definitions - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
================== 154 failed, 920 passed, 1 skipped in 9.63s ==================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 22 packages failed to build:

- babeldoc
- babeldoc.dist
- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- sasview
- sasview.dist
- vunnel
- vunnel.dist

  :white_check_mark: 16 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- python313Packages.docformatter
- python313Packages.docformatter.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.untokenize
- python313Packages.untokenize.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.docformatter
- python314Packages.docformatter.dist
- python314Packages.untokenize
- python314Packages.untokenize.dist

---

Error logs: `x86_64-darwin`

python313Packages.pyhanko
<pre>checking for references to /nix/build/nix-35825-2235955464/ in /nix/store/ys6ll3d69q1pvqxmk0k9m1mplwwyc8bw-python3.13-pyhanko-0.31.0-dist...
patching script interpreter paths in /nix/store/ys6ll3d69q1pvqxmk0k9m1mplwwyc8bw-python3.13-pyhanko-0.31.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 6 seconds
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyhanko
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;tests/cli_tests&quot; does not match any paths. Aborting</pre>

python314Packages.xsdata
<pre>FAILED tests/integration/test_docstrings.py::test_generate_accessible_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_docstrings.py::test_generate_blank_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client_with_soap_fault - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_wsdl_codegen - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_primer.py::test_primer_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_series.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_stripe.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_type_mapping.py::TypeMappingTests::test_type_mapping - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_wrapper.py::test_xml_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_create - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read_with_wrong_value - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/xsd/test_annotation_base.py::AnnotationBaseTest::test_property_display_help - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_generate_with_configuration_file - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_init_config - AssertionError: XmlContextError(&#x27;Failed to detect the declared class for fi...
FAILED tests/test_cli.py::CliTests::test_init_config_when_file_exists - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_definitions - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
================= 154 failed, 920 passed, 1 skipped in 23.63s ==================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- pyhanko-cli
- pyhanko-cli.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python314Packages.entsoe-apy
- python314Packages.entsoe-apy.dist
- python314Packages.pyhanko
- python314Packages.pyhanko.dist
- python314Packages.xhtml2pdf
- python314Packages.xhtml2pdf.dist
- python314Packages.xsdata
- python314Packages.xsdata-pydantic
- python314Packages.xsdata-pydantic.dist
- python314Packages.xsdata.dist
- vunnel
- vunnel.dist

  :white_check_mark: 16 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- python313Packages.docformatter
- python313Packages.docformatter.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.untokenize
- python313Packages.untokenize.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- python314Packages.docformatter
- python314Packages.docformatter.dist
- python314Packages.untokenize
- python314Packages.untokenize.dist

---

Error logs: `aarch64-darwin`

python313Packages.pyhanko
<pre>stripping (with command strip and flags -S) in  /nix/store/01nsghd9rykskdxracy2flgkan68dbrx-python3.13-pyhanko-0.31.0/lib
checking for references to /nix/build/nix-14598-1956812844/ in /nix/store/yrd65xyihcm0lsww8gyhlqrg4pn1z57z-python3.13-pyhanko-0.31.0-dist...
patching script interpreter paths in /nix/store/yrd65xyihcm0lsww8gyhlqrg4pn1z57z-python3.13-pyhanko-0.31.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyhanko
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;tests/cli_tests&quot; does not match any paths. Aborting</pre>

python314Packages.xsdata
<pre>FAILED tests/integration/test_docstrings.py::test_generate_accessible_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_docstrings.py::test_generate_blank_docstrings - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_client_with_soap_fault - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_hello_rpc.py::HelloRpcServiceTests::test_wsdl_codegen - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_primer.py::test_primer_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_series.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_stripe.py::test_json_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_type_mapping.py::TypeMappingTests::test_type_mapping - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/integration/test_wrapper.py::test_xml_documents - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_create - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/test_config.py::GeneratorConfigTests::test_read_with_wrong_value - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/models/xsd/test_annotation_base.py::AnnotationBaseTest::test_property_display_help - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_generate_with_configuration_file - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/test_cli.py::CliTests::test_init_config - AssertionError: XmlContextError(&#x27;Failed to detect the declared class for fi...
FAILED tests/test_cli.py::CliTests::test_init_config_when_file_exists - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_definitions - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
FAILED tests/utils/test_downloader.py::DownloaderTests::test_wget_with_schema - xsdata.exceptions.XmlContextError: Failed to detect the declared class for ...
================= 154 failed, 920 passed, 1 skipped in 14.35s ==================</pre>
