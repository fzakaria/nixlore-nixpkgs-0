From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastavro: 1.12.0 -> 1.12.1
Date: Thu, 08 Jan 2026 22:56:14 +0000
Message-ID: <475726.c3726241572@nixpkgs.nixlore.dev>
In-Reply-To: <475726@nixpkgs.nixlore.dev>
References: <475726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475726#issuecomment-3726241572
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failed packages also fail on master.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475726`
Commit: `b4174797689289372dad275e36a2479d8db0a541`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- pretix
- pretix.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python314Packages.acquire
- python314Packages.acquire.dist
- python314Packages.dissect
- python314Packages.dissect-cobaltstrike
- python314Packages.dissect-cobaltstrike.dist
- python314Packages.dissect-target
- python314Packages.dissect-target.dist
- python314Packages.dissect.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.pulsar-client
- python314Packages.pulsar-client.dist

  :white_check_mark: 128 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- gpt-cli
- gpt-cli.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.confluent-kafka
- python313Packages.confluent-kafka.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.fastavro
- python313Packages.fastavro.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.hdfs
- python313Packages.hdfs.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.cohere
- python314Packages.cohere.dist
- python314Packages.confluent-kafka
- python314Packages.confluent-kafka.dist
- python314Packages.fastavro
- python314Packages.fastavro.dist
- python314Packages.flow-record
- python314Packages.flow-record.dist
- python314Packages.hdfs
- python314Packages.hdfs.dist
- python314Packages.kombu
- python314Packages.kombu.dist
- python314Packages.llm-command-r
- python314Packages.llm-command-r.dist
- python314Packages.llmx
- python314Packages.llmx.dist
- python314Packages.nameko
- python314Packages.nameko.dist
- python314Packages.pytest-celery
- python314Packages.pytest-celery.dist
- swh
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

pretix
<pre>src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/39k4sh241fk47rgx7gs8zmv2lmlxbqp7-python3.12-vobject-0.9.9/lib/python3.12/site-packages/vobject/icalendar.py:1751: PytzUsageWarning: The localize method is no longer necessary, as this time zone supports the fold attribute (PEP 495). For more details on migrating to a PEP 495-compliant implementation, see https://pytz-deprecation-shim.readthedocs.io/en/latest/migration.html
    return tzinfo.localize(datetime.datetime(year, month, day, hour, minute, second))

src/tests/presale/test_event.py::EventLocaleTest::test_english_no_region_set
src/tests/presale/test_event.py::EventLocaleTest::test_english_region_US
src/tests/presale/test_event.py::EventLocaleTest::test_german_region_US
src/tests/presale/test_locale.py::LocaleTest::test_set_locale_cookie
  /build/source/src/pretix/presale/views/locale.py:63: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(

src/tests/presale/test_widget.py::WidgetCartTest::test_iframe_entry_view_wrapper
  /build/source/src/pretix/presale/views/__init__.py:559: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(&#x27;%a, %d-%b-%Y %H:%M:%S GMT&#x27;),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/api/test_orders.py::test_orderposition_detail - AssertionError: assert {&#x27;addon_to&#x27;: ... &#x27;Peter&#x27;, ...} == {&#x27;id&#x27;: 1, &#x27;or...gi...
= 1 failed, 5642 passed, 19 skipped, 1 xfailed, 65 warnings, 3 rerun in 209.23s (0:03:29) =</pre>

python313Packages.pyiceberg
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/integration -k not\ \(test_token_200\)\ and\ not\ \(test_token_200_without_optional_fields\)\ and\ not\ \(test_token_with_default_scope\)\ and\ not\ \(test_token_with_optional_oauth_params\)\ and\ not\ \(test_token_with_custom_scope\)\ and\ not\ \(test_datafusion_register_pyiceberg_tabl\)\ and\ not\ \(test_create_hive_client_with_kerberos\)\ and\ not\ \(test_create_hive_client_with_kerberos_using_context_manager\)\ and\ not\ \(test_checking_if_a_file_exists\)\ and\ not\ \(test_closing_a_file\)\ and\ not\ \(test_fsspec_file_tell\)\ and\ not\ \(test_fsspec_getting_length_of_file\)\ and\ not\ \(test_fsspec_pickle_round_trip_s3\)\ and\ not\ \(test_fsspec_raise_on_opening_file_not_found\)\ and\ not\ \(test_fsspec_read_specified_bytes_for_file\)\ and\ not\ \(test_fsspec_write_and_read_file\)\ and\ not\ \(test_writing_avro_file\)\ and\ not\ \(test_fsspec_converting_an_outputfile_to_an_inputfile_gcs\)\ and\ not\ \(test_fsspec_new_input_file_gcs\)\ and\ not\ \(test_fsspec_new_output_file_gcs\)\ and\ not\ \(test_fsspec_pickle_roundtrip_gcs\)\ and\ not\ \(test_config_200\)\ and\ not\ \(test_fsspec_converting_an_outputfile_to_an_inputfile_adls\)\ and\ not\ \(test_fsspec_new_abfss_output_file_adls\)\ and\ not\ \(test_fsspec_new_input_file_adls\)\ and\ not\ \(test_fsspec_pickle_round_trip_aldfs\)\ and\ not\ \(test_partitioned_write\)\ and\ not\ \(test_token_200_w_oauth2_server_uri\)\ and\ not\ \(test_converting_an_outputfile_to_an_inputfile_adls\)\ and\ not\ \(test_file_tell_adls\)\ and\ not\ \(test_getting_length_of_file_adls\)\ and\ not\ \(test_new_input_file_adls\)\ and\ not\ \(test_new_output_file_adls\)\ and\ not\ \(test_raise_on_opening_file_not_found_adls\)\ and\ not\ \(test_read_specified_bytes_for_file_adls\)\ and\ not\ \(test_write_and_read_file_adls\)\ and\ not\ \(test_getting_length_of_file_gcs\)\ and\ not\ \(test_read_not_struct_type\) -Wignore::ResourceWarning
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:52: in &lt;module&gt;
    from pyiceberg.catalog import Catalog, load_catalog
pyiceberg/catalog/__init__.py:52: in &lt;module&gt;
    from pyiceberg.serializers import ToOutputFile
pyiceberg/serializers.py:25: in &lt;module&gt;
    from pyiceberg.table.metadata import TableMetadata, TableMetadataUtil
pyiceberg/table/__init__.py:84: in &lt;module&gt;
    from pyiceberg.table.metadata import (
pyiceberg/table/metadata.py:347: in &lt;module&gt;
    class TableMetadataV1(TableMetadataCommonFields, IcebergBaseModel):
pyiceberg/table/metadata.py:365: in TableMetadataV1
    @model_validator(mode=&quot;after&quot;)
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/vl8j9xwmachvg3x55p2l3scl40baxhmh-python3.13-pydantic-2.12.4/lib/python3.13/site-packages/pydantic/functional_validators.py:725: in dec
    warnings.warn(
E   pydantic.warnings.PydanticDeprecatedSince212: Using `@model_validator` with mode=&#x27;after&#x27; on a classmethod is deprecated. Instead, use an instance method. See the documentation at https://docs.pydantic.dev/2.12/concepts/validators/#model-after-validator. Deprecated in Pydantic V2.12 to be removed in V3.0.</pre>

python313Packages.tensorflow-datasets
<pre>ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_seekavoid_arena01/rlu_dmlab_seekavoid_arena01_test.py::RluDmlabSeekavoidArena01Test::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/dataset_builder_read_test.py::test_registered_logger_is_called - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_locomotion/rlu_locomotion_test.py::RluLocomotionTest::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_locomotion/rlu_locomotion_test.py::RluLocomotionTest::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_few/rlu_dmlab_explore_object_rewards_few_test.py::RluDmlabExploreObjectRewardsFewTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/structured/web_graph/web_graph_test.py::WebGraphTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/robotics/mt_opt/mt_opt_test.py::MtOptTestRlds::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_locomotion/rlu_locomotion_test.py::RluLocomotionTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_locomotion/rlu_locomotion_test.py::RluLocomotionTest::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_baseclass - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_info - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_registered - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_session - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/decode/partial_decode_test.py::test_partial_decode - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/rl_unplugged/rlu_dmlab_explore_object_rewards_many/rlu_dmlab_explore_object_rewards_many_test.py::RluDmlabExploreObjectRewardsManyTest::test_tags_are_valid - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
ERROR tensorflow_datasets/core/decode/partial_decode_test.py::test_partial_decode_with_skip_decode - ModuleNotFoundError: No module named &#x27;importlib_resources&#x27;
= 36 failed, 3194 passed, 570 skipped, 614 warnings, 128 errors in 203.32s (0:03:23) =</pre>
