From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nibabel: cleanup, fix on darwin
Date: Thu, 15 Jan 2026 09:55:54 +0000
Message-ID: <480291.c3753854225@nixpkgs.nixlore.dev>
In-Reply-To: <480291@nixpkgs.nixlore.dev>
References: <480291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480291#issuecomment-3753854225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480291`
Commit: `bca3dcb30cfacf2572b25c3c46b963c7de49350e`

---
### `x86_64-linux`

  :white_check_mark: 72 packages built:

- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist

---
### `aarch64-linux`

  :white_check_mark: 64 packages built:

- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.heudiconv
- python314Packages.heudiconv.dist
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nipype
- python314Packages.nipype.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.niworkflows
- python314Packages.niworkflows.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist

---
### `aarch64-darwin`

  :x: 18 packages failed to build:

- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python314Packages.deid
- python314Packages.deid.dist
- python314Packages.dicomweb-client
- python314Packages.dicomweb-client.dist
- python314Packages.pylibjpeg-rle
- python314Packages.pylibjpeg-rle.dist
- python314Packages.pynetdicom
- python314Packages.pynetdicom.dist
- python314Packages.spyder-kernels
- python314Packages.spyder-kernels.dist

  :white_check_mark: 74 packages built:

- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- python314Packages.dcmstack
- python314Packages.dcmstack.dist
- python314Packages.dicom-numpy
- python314Packages.dicom-numpy.dist
- python314Packages.dicom2nifti
- python314Packages.dicom2nifti.dist
- python314Packages.dipy
- python314Packages.dipy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.intensity-normalization
- python314Packages.intensity-normalization.dist
- python314Packages.nibabel
- python314Packages.nibabel.dist
- python314Packages.nilearn
- python314Packages.nilearn.dist
- python314Packages.nipy
- python314Packages.nipy.dist
- python314Packages.nitime
- python314Packages.nitime.dist
- python314Packages.nitransforms
- python314Packages.nitransforms.dist
- python314Packages.pybids
- python314Packages.pybids.dist
- python314Packages.pydicom
- python314Packages.pydicom.dist
- python314Packages.pylibjpeg
- python314Packages.pylibjpeg.dist
- python314Packages.pyorthanc
- python314Packages.pyorthanc.dist
- python314Packages.templateflow
- python314Packages.templateflow.dist
- python314Packages.trx-python
- python314Packages.trx-python.dist
- python314Packages.xnatpy
- python314Packages.xnatpy.dist

---

Error logs: `aarch64-darwin`

python313Packages.deid
<pre>copying build/lib/deid/tests/test_dicom_utils.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_utils_files.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_data.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_sequence_jitter.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_cli.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/Xtest_dicom_header.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_remove_action.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_replace_action.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/tests/test_deid_recipe.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid
creating build/bdist.macosx-14.0-arm64/wheel/deid/utils
copying build/lib/deid/utils/actions.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/utils
copying build/lib/deid/utils/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/utils
copying build/lib/deid/utils/fileio.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/utils
creating build/bdist.macosx-14.0-arm64/wheel/deid/main
copying build/lib/deid/main/identifiers.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/main
copying build/lib/deid/main/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/main
copying build/lib/deid/main/inspect.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/main
creating build/bdist.macosx-14.0-arm64/wheel/deid/data
copying build/lib/de</pre>

python313Packages.dicomweb-client
<pre>        if address_family == af_unix and fd is None:
            server_address = t.cast(str, server_address)

            if os.path.exists(server_address):
                os.unlink(server_address)

        # Bind and activate will be handled manually, it should only
        # happen if we&#x27;re not using a socket that was already set up.
        super().__init__(
            server_address,  # type: ignore[arg-type]
            handler,
            bind_and_activate=False,
        )

        if fd is None:
            # No existing socket descriptor, do bind_and_activate=True.
            try:
&gt;               self.server_bind()

/nix/store/x240msaag55zqhj7q7isr7rv9xa1rnj3-python3.13-werkzeug-3.1.3/lib/python3.13/site-pac</pre>

python313Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/ipbnl16pmkzfs7jhfbvzqf7vrppj7m1q-python3.13-pylibjpeg-data-unstable-2024-03-28/lib/python3.13/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/v7s41khzgx73fd363f4ci83bm078balw-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/v7s41khzgx73fd363f4ci83bm078balw-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7s41khzgx73fd363f4ci83bm078balw-python3.13-pydicom-3.0.1/lib/python3.13/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.26s ===============================</pre>

python313Packages.pynetdicom
<pre>
self = &lt;pynetdicom.tests.test_timer.TestTimer object at 0x10a62cd60&gt;

    def test_start_stop(self):
        &quot;&quot;&quot;Test Timer stops.&quot;&quot;&quot;
        timer = Timer(0.2)
        timer.start()
        time.sleep(0.1)
        timer.stop()
        time.sleep(0.5)
&gt;       assert not timer.expired
E       assert not True
E        +  where True = &lt;pynetdicom.timer.Timer object at 0x10ab06c30&gt;.expired

pynetdicom/tests/test_timer.py:62: AssertionError
=========================== short test summary info ============================
FAILED pynetdicom/tests/test_assoc.py::TestAssociationSendCGet::test_rsp_success - assert False
FAILED pynetdicom/tests/test_service_verification.py::TestVerificationServiceClass::test_dimse_network_timeout - assert (0000,0900) S...         US: 0 ==
FAILED pynetdicom/tests/test_timer.py::TestTimer::test_start_stop - assert not True
==== 3 failed, 2388 passed, 4 skipped, 594 deselected in 622.61s (0:10:22) =====</pre>

python314Packages.deid
<pre>copying build/lib/deid/tests/test_deid_recipe.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/tests
copying build/lib/deid/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid
creating build/bdist.macosx-14.0-arm64/wheel/deid/utils
copying build/lib/deid/utils/actions.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/utils
copying build/lib/deid/utils/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/utils
copying build/lib/deid/utils/fileio.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/utils
creating build/bdist.macosx-14.0-arm64/wheel/deid/main
copying build/lib/deid/main/identifiers.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/main
copying build/lib/deid/main/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/main
copying build/lib/deid/main/inspect.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/main
creating build/bdist.macosx-14.0-arm64/wheel/deid/data
copying build/lib/deid/data/deid.dicom.ultrasound -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/data
copying build/lib/deid/data/deid.dicom -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/data
copying build/lib/deid/data/__init__.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/data
copying build/lib/deid/data/deid.dicom.xray.chest -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/data
creating build/bdist.macosx-14.0-arm64/wheel/deid/dicom
copying build/lib/deid/dicom/tags.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/dicom
copying build/lib/deid/dicom/fields.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/dicom
copying build/lib/deid/dicom/header.py -&gt; build/bdist.macosx-14.0-arm64/wheel/./deid/dicom
copying build/lib/deid/dicom/config.json -</pre>

python314Packages.dicomweb-client
<pre>tests/test_web.py::test_load_xml_response
  /nix/store/2vikcbpg7ffckj4n9vl2chzr3zsgj3lr-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/valuerep.py:440: UserWarning: A value of type &#x27;str&#x27; cannot be assigned to a tag with VR US.
    warn_and_log(msg)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_file.py::test_search_for_studies_with_filters - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_series_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_study - assert 0 &gt; 0
FAILED tests/test_file.py::test_search_for_instances_in_series - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_study_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_series_metadata - assert 0 &gt; 0
FAILED tests/test_file.py::test_retrieve_instance_metadata - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_rle - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_default_media_type - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_with_any_transfer_syntax - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
FAILED tests/test_file.py::test_retrieve_instance_frames_rendered - requests.exceptions.HTTPError: 500 Server Error:  Could not find instance &quot;...
================= 13 failed, 288 passed, 13 warnings in 52.25s =================</pre>

python314Packages.pylibjpeg-rle
<pre>    INDEX_LEE = get_indexed_datasets(&quot;1.2.840.10008.1.2.1&quot;)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/qcd23s81xdmc5l7d2qqkc2k3vqwh24wj-python3.14-pylibjpeg-data-unstable-2024-03-28/lib/python3.14/site-packages/ljdata/manager.py:79: in get_indexed_datasets
    index[fname][&quot;ds&quot;] = dcmread(fpath)
                         ^^^^^^^^^^^^^^
/nix/store/2vikcbpg7ffckj4n9vl2chzr3zsgj3lr-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/filereader.py:1078: in dcmread
    dataset = read_partial(
/nix/store/2vikcbpg7ffckj4n9vl2chzr3zsgj3lr-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/filereader.py:839: in read_partial
    preamble = read_preamble(fileobj, force)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/2vikcbpg7ffckj4n9vl2chzr3zsgj3lr-python3.14-pydicom-3.0.1/lib/python3.14/site-packages/pydicom/filereader.py:784: in read_preamble
    raise InvalidDicomError(
E   pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Information header or the &#x27;DICM&#x27; prefix is missing from the header. Use force=True to force reading.
=========================== short test summary info ============================
ERROR tests/test_decode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_encode.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_handler.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
ERROR tests/test_utils.py - pydicom.errors.InvalidDicomError: File is missing DICOM File Meta Informati...
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 0.41s ===============================</pre>

python314Packages.pynetdicom
<pre>FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_collision_req_ap_abort - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_n_event_report - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_acse.py::TestNegotiateRelease::test_release_c_echo_request - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_default_arguments - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_custom_request_handler - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestMakeServer::test_aet_bytes_deprecation - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_ae_title - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestStartServer::test_contexts - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEVerificationSCP::test_start_server_keyboard_interrupt - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEPresentationSCU::test_associate_context - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEGoodTimeoutSetters::test_active_acse - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEGoodTimeoutSetters::test_active_dimse - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEGoodTimeoutSetters::test_active_network - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEGoodTimeoutSetters::test_active_connection - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEGoodMiscSetters::test_require_calling_aet - OSError: [Errno 48] Address already in use
FAILED pynetdicom/tests/test_ae.py::TestAEGoodMiscSetters::test_require_called_aet - OSError: [Errno 48] Address already in use
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/pathlib/__init__.py:927: KeyboardInterrupt
(to show a full traceback on KeyboardInterrupt use --full-trace)
========== 135 failed, 72 passed, 594 deselected, 1 warning in 7.30s ===========</pre>

python314Packages.spyder-kernels
<pre>        &lt;class &#x27;OSError&#x27;&gt;
        Kernel failed to start:
b&#x27;Traceback (most recent call last):\n  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;\n    from spyder_kernels.console import start; start.main()\n                                              ~~~~~~~~~~^^\n  File &quot;/nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/start.py&quot;, line 177, in main\n    kernelapp.initialize()\n    ~~~~~~~~~~~~~~~~~~~~^^\n  File &quot;/nix/store/yxdl8v5wdkrsw72lriysh3fwjhhfm3kz-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/config/application.py&quot;, line 118, in inner\n    return method(app, *args, **kwargs)\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 692, in initialize\n    self.init_sockets()\n    ~~~~~~~~~~~~~~~~~^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 331, in init_sockets\n    self.shell_port = self._bind_socket(self.shell_socket, self.shell_port)\n                      ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 253, in _bind_socket\n    return self._try_bind_socket(s, port)\n           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 227, in _try_bind_socket\n    port = s.bind_to_random_port(iface)\n  File &quot;/nix/store/36js9rk7ik81m82shjyffqsm9wpralb3-python3.14-pyzmq-27.0.1/lib/python3.14/site-packages/zmq/sugar/socket.py&quot;, line 504, in bind_to_random_port\n    self.bind(f&quot;{addr}:*&quot;)\n    ~~~~~~~~~^^^^^^^^^^^^^\n  File &quot;/nix/store/36js9rk7ik81m82shjyffqsm9wpralb3-python3.14-pyzmq-27.0.1/lib/python3.14/site-packages/zmq/sugar/socket.py&quot;, line 320, in bind\n    super().bind(addr)\n    ~~~~~~~~~~~~^^^^^^\n  File &quot;zmq/backend/cython/_zmq.py&quot;, line 998, in zmq.backend.cython._zmq.Socket.bind\n  File &quot;zmq/backend/cython/_zmq.py&quot;, line 187, in zmq.backend.cython._zmq._check_rc\nzmq.error.ZMQError: Operation not permitted (addr=\&#x27;tcp://127.0.0.1:*\&#x27;)\nException ignored in atexit callback &lt;bound method SpyderKernelApp.close of &lt;spyder_kernels.console.kernelapp.SpyderKernelApp object at 0x16a0323c0&gt;&gt;:\nTraceback (most recent call last):\n  File &quot;/nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/kernelapp.py&quot;, line 74, in close\n    socket = self.kernel.loopback_socket\nAttributeError: \&#x27;NoneType\&#x27; object has no attribute \&#x27;loopback_socket\&#x27;\n&#x27;
        [&lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:344&gt;, &lt;TracebackEntry /nix/store/447gx7k62mhcgxla26bzn6cgk1f99j8j-python3.14-flaky-3.8.1/lib/python3.14/site-packages/flaky/flaky_pytest_plugin.py:146&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/logging.py:850&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/capture.py:900&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/skipping.py:263&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:178&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:1671&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:157&gt;, &lt;TracebackEntry /nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/tests/test_console_kernel.py:523&gt;, &lt;TracebackEntry /nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/contextlib.py:141&gt;, &lt;TracebackEntry /nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/tests/test_console_kernel.py:89&gt;]
test_cwd_in_sys_path failed (1 runs remaining out of 3).
        &lt;class &#x27;OSError&#x27;&gt;
        Kernel failed to start:
b&#x27;Traceback (most recent call last):\n  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;\n    from spyder_kernels.console import start; start.main()\n                                              ~~~~~~~~~~^^\n  File &quot;/nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/start.py&quot;, line 177, in main\n    kernelapp.initialize()\n    ~~~~~~~~~~~~~~~~~~~~^^\n  File &quot;/nix/store/yxdl8v5wdkrsw72lriysh3fwjhhfm3kz-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/config/application.py&quot;, line 118, in inner\n    return method(app, *args, **kwargs)\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 692, in initialize\n    self.init_sockets()\n    ~~~~~~~~~~~~~~~~~^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 331, in init_sockets\n    self.shell_port = self._bind_socket(self.shell_socket, self.shell_port)\n                      ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 253, in _bind_socket\n    return self._try_bind_socket(s, port)\n           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 227, in _try_bind_socket\n    port = s.bind_to_random_port(iface)\n  File &quot;/nix/store/36js9rk7ik81m82shjyffqsm9wpralb3-python3.14-pyzmq-27.0.1/lib/python3.14/site-packages/zmq/sugar/socket.py&quot;, line 504, in bind_to_random_port\n    self.bind(f&quot;{addr}:*&quot;)\n    ~~~~~~~~~^^^^^^^^^^^^^\n  File &quot;/nix/store/36js9rk7ik81m82shjyffqsm9wpralb3-python3.14-pyzmq-27.0.1/lib/python3.14/site-packages/zmq/sugar/socket.py&quot;, line 320, in bind\n    super().bind(addr)\n    ~~~~~~~~~~~~^^^^^^\n  File &quot;zmq/backend/cython/_zmq.py&quot;, line 998, in zmq.backend.cython._zmq.Socket.bind\n  File &quot;zmq/backend/cython/_zmq.py&quot;, line 187, in zmq.backend.cython._zmq._check_rc\nzmq.error.ZMQError: Operation not permitted (addr=\&#x27;tcp://127.0.0.1:*\&#x27;)\nException ignored in atexit callback &lt;bound method SpyderKernelApp.close of &lt;spyder_kernels.console.kernelapp.SpyderKernelApp object at 0x11d14a270&gt;&gt;:\nTraceback (most recent call last):\n  File &quot;/nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/kernelapp.py&quot;, line 74, in close\n    socket = self.kernel.loopback_socket\nAttributeError: \&#x27;NoneType\&#x27; object has no attribute \&#x27;loopback_socket\&#x27;\n&#x27;
        [&lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:344&gt;, &lt;TracebackEntry /nix/store/447gx7k62mhcgxla26bzn6cgk1f99j8j-python3.14-flaky-3.8.1/lib/python3.14/site-packages/flaky/flaky_pytest_plugin.py:146&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/logging.py:850&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/capture.py:900&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/skipping.py:263&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:178&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:1671&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:157&gt;, &lt;TracebackEntry /nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/tests/test_console_kernel.py:523&gt;, &lt;TracebackEntry /nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/contextlib.py:141&gt;, &lt;TracebackEntry /nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/tests/test_console_kernel.py:89&gt;]
test_cwd_in_sys_path failed; it passed 0 out of the required 1 times.
        &lt;class &#x27;OSError&#x27;&gt;
        Kernel failed to start:
b&#x27;Traceback (most recent call last):\n  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;\n    from spyder_kernels.console import start; start.main()\n                                              ~~~~~~~~~~^^\n  File &quot;/nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/start.py&quot;, line 177, in main\n    kernelapp.initialize()\n    ~~~~~~~~~~~~~~~~~~~~^^\n  File &quot;/nix/store/yxdl8v5wdkrsw72lriysh3fwjhhfm3kz-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/config/application.py&quot;, line 118, in inner\n    return method(app, *args, **kwargs)\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 692, in initialize\n    self.init_sockets()\n    ~~~~~~~~~~~~~~~~~^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 331, in init_sockets\n    self.shell_port = self._bind_socket(self.shell_socket, self.shell_port)\n                      ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 253, in _bind_socket\n    return self._try_bind_socket(s, port)\n           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^\n  File &quot;/nix/store/g8bvmkqi61nh12mgyqpykbq87l1dv254-python3.14-ipykernel-6.30.1/lib/python3.14/site-packages/ipykernel/kernelapp.py&quot;, line 227, in _try_bind_socket\n    port = s.bind_to_random_port(iface)\n  File &quot;/nix/store/36js9rk7ik81m82shjyffqsm9wpralb3-python3.14-pyzmq-27.0.1/lib/python3.14/site-packages/zmq/sugar/socket.py&quot;, line 504, in bind_to_random_port\n    self.bind(f&quot;{addr}:*&quot;)\n    ~~~~~~~~~^^^^^^^^^^^^^\n  File &quot;/nix/store/36js9rk7ik81m82shjyffqsm9wpralb3-python3.14-pyzmq-27.0.1/lib/python3.14/site-packages/zmq/sugar/socket.py&quot;, line 320, in bind\n    super().bind(addr)\n    ~~~~~~~~~~~~^^^^^^\n  File &quot;zmq/backend/cython/_zmq.py&quot;, line 998, in zmq.backend.cython._zmq.Socket.bind\n  File &quot;zmq/backend/cython/_zmq.py&quot;, line 187, in zmq.backend.cython._zmq._check_rc\nzmq.error.ZMQError: Operation not permitted (addr=\&#x27;tcp://127.0.0.1:*\&#x27;)\nException ignored in atexit callback &lt;bound method SpyderKernelApp.close of &lt;spyder_kernels.console.kernelapp.SpyderKernelApp object at 0x1265ae270&gt;&gt;:\nTraceback (most recent call last):\n  File &quot;/nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/kernelapp.py&quot;, line 74, in close\n    socket = self.kernel.loopback_socket\nAttributeError: \&#x27;NoneType\&#x27; object has no attribute \&#x27;loopback_socket\&#x27;\n&#x27;
        [&lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:344&gt;, &lt;TracebackEntry /nix/store/447gx7k62mhcgxla26bzn6cgk1f99j8j-python3.14-flaky-3.8.1/lib/python3.14/site-packages/flaky/flaky_pytest_plugin.py:146&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/logging.py:850&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/capture.py:900&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:139&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/skipping.py:263&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/runner.py:178&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:1671&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py:512&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py:120&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:167&gt;, &lt;TracebackEntry /nix/store/03sjzj10wqjr3fjhn7df4r9r4x2i0i91-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py:121&gt;, &lt;TracebackEntry /nix/store/hbyxhww3zmaqqf44rpif52pphiprrp1f-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/python.py:157&gt;, &lt;TracebackEntry /nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/tests/test_console_kernel.py:523&gt;, &lt;TracebackEntry /nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/contextlib.py:141&gt;, &lt;TracebackEntry /nix/var/nix/builds/nix-59825-4279580752/source/spyder_kernels/console/tests/test_console_kernel.py:89&gt;]

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED spyder_kernels/console/tests/test_console_kernel.py::test_cwd_in_sys_path - OSError: Kernel failed to start:
FAILED spyder_kernels/console/tests/test_console_kernel.py::test_functions_with_locals_in_pdb - AttributeError: &#x27;Frame&#x27; object has no attribute &#x27;f_locals&#x27;. Did you mean: &#x27;...
===== 2 failed, 98 passed, 8 skipped, 11 deselected, 67 warnings in 17.02s =====</pre>
