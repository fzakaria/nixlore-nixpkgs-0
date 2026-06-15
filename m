From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.debugpy: 1.8.20 -> 1.8.21
Date: Mon, 15 Jun 2026 15:59:45 +0000
Message-ID: <529279.c4709804884@nixpkgs.nixlore.dev>
In-Reply-To: <529279@nixpkgs.nixlore.dev>
References: <529279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529279#issuecomment-4709804884
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529279`
Commit: `37f1a3b30a636e1131d87349b4c240b62be35e1b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- inventree
- python314Packages.pulumi
- python314Packages.pulumi-aws

  :white_check_mark: 111 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide
- froide-govplan
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mediagoblin
- paperless-ngx
- pretalx
- pretix
- python-matter-server
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.debugpy
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.evohome-async
- python313Packages.flower
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-wheels
- python313Packages.matter-python-client
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-command
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-kubernetes
- python313Packages.pulumi-linode
- python313Packages.pulumi-random
- python313Packages.pulumiverse-talos
- python313Packages.pytest-celery
- python313Packages.python-matter-server
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.debugpy
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.evohome-async
- python314Packages.flower
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-wheels
- python314Packages.matter-python-client
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.python-matter-server
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.debugpy
- tests.home-assistant-components.default_config
- tests.home-assistant-components.evohome
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yolink
- vscode-extensions.ms-python.python
- weblate

---

inventree
<pre>    ^^^^^^^^^^^^^^^
AssertionError: 15.636359930038452 not less than or equal to 15

----------------------------------------------------------------------
Ran 812 tests in 105.816s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

python314Packages.pulumi
<pre>FAILED lib/test/test_broken_dynamic_provider.py::test_pulumi_broken_dynamic_provider - Failed: DID NOT RAISE &lt;class &#x27;AssertionError&#x27;&gt;
FAILED lib/test/test_next_serialize.py::InputTypeSerializationTests::test_input_type_with_dict_property - AssertionError: {&#x27;tagArgs&#x27;: {&#x27;c&#x27;: &#x27;hello&#x27;, &#x27;foo_baz&#x27;: &#x27;world&#x27;}} != {}
FAILED lib/test/test_next_serialize.py::InputTypeSerializationTests::test_list_dict_input_type - AssertionError: {&#x27;a&#x27;: [&#x27;hi&#x27;], &#x27;b&#x27;: [&#x27;there&#x27;], &#x27;c&#x27;: {&#x27;hello&#x27;: &#x27;world&#x27;}, &#x27;d&#x27;:...
FAILED lib/test/test_next_serialize.py::InputTypeSerializationTests::test_simple_input_type - AssertionError: {&#x27;firstArg&#x27;: &#x27;hello&#x27;, &#x27;secondArg&#x27;: 42} != {}
FAILED lib/test/test_next_serialize.py::TypeMetaDataSerializationTests::test_serialize - Exception: Should not be raised for key &#x27;the_first&#x27;
FAILED lib/test/test_runtime_to_json.py::ToJSONTests::test_to_json_basic_input_type - TypeError: __create_fn__.&lt;locals&gt;.__init__() got an unexpected keyword argu...
FAILED lib/test/test_runtime_to_json.py::ToJSONTests::test_to_json_nested_input_type - TypeError: __create_fn__.&lt;locals&gt;.__init__() got an unexpected keyword argu...
FAILED lib/test/test_translate_output_properties.py::TranslateOutputPropertiesTests::test_any - AttributeError: &#x27;OutputTypeWithAny&#x27; object has no attribute &#x27;value_dict&#x27;
FAILED lib/test/test_translate_output_properties.py::TranslateOutputPropertiesTests::test_individual_values - TypeError: TranslateOutputPropertiesTests.test_individual_values.&lt;locals&gt;.M...
FAILED lib/test/test_translate_output_properties.py::TranslateOutputPropertiesTests::test_int - AttributeError: &#x27;OutputTypeWithInt&#x27; object has no attribute &#x27;value_dict&#x27;
FAILED lib/test/test_translate_output_properties.py::TranslateOutputPropertiesTests::test_nested_types - KeyError: &#x27;thirdArg&#x27;
FAILED lib/test/test_translate_output_properties.py::TranslateOutputPropertiesTests::test_nested_types_raises - AssertionError: AssertionError not raised
FAILED lib/test/test_translate_output_properties.py::TranslateOutputPropertiesTests::test_translate - AssertionError: &lt;pulumi._types._Property object at 0x7ffff2f5a190&gt; != &#x27;hello&#x27;
FAILED lib/test/test_types_input_type.py::InputTypeTests::test_input_type - TypeError: __create_fn__.&lt;locals&gt;.__init__() got an unexpected keyword argu...
FAILED lib/test/test_types_input_type.py::InputTypeTests::test_input_type_defaults - AssertionError: &#x27;foo&#x27; != &lt;pulumi._types._Property object at 0x7ffff318f2f0&gt;
FAILED lib/test/test_types_input_type_types.py::InputTypeTypesTests::test_input_type_types - AssertionError: {&#x27;a&#x27;: &lt;class &#x27;str&#x27;&gt;, &#x27;b&#x27;: &lt;class &#x27;str&#x27;&gt;, &#x27;[457 chars]oo&#x27;&gt;} ...
FAILED lib/test/test_types_output_type.py::InputTypeTests::test_output_type - AssertionError: &#x27;hello&#x27; != &lt;pulumi._types._Property object at 0x7ffff3483890&gt;
FAILED lib/test/test_types_output_type.py::InputTypeTests::test_output_type_types - AssertionError: {&#x27;firstValue&#x27;: &lt;class &#x27;str&#x27;&gt;, &#x27;secondValue&#x27;: &lt;class &#x27;float&#x27;...
FAILED lib/test/test_types_resource_types.py::ResourceTypesTests::test_resource_types - AssertionError: {&#x27;foo&#x27;: &lt;class &#x27;str&#x27;&gt;} != {}
===== 22 failed, 396 passed, 1 deselected, 4 warnings in 81.01s (0:01:21) ======</pre>
