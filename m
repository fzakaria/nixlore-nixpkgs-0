From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.0.26 -> 3.2.1
Date: Sun, 21 Sep 2025 18:47:20 +0000
Message-ID: <441824.c3316187109@nixpkgs.nixlore.dev>
In-Reply-To: <441824@nixpkgs.nixlore.dev>
References: <441824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441824#issuecomment-3316187109
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441824`
Commit: `5de21f8a247f0cf3cea2a38caf16d99ae7ff89be`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 6 packages failed to build:

- expliot
- expliot.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python313Packages.dipy
- python313Packages.dipy.dist

  :white_check_mark: 156 packages built:

- ants
- c3d
- elastix
- ezminc
- gdcm
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- mrtrix
- octavePackages.dicom
- otb
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.itk
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.medvol
- python312Packages.medvol.dist
- python312Packages.napari-nifti
- python312Packages.napari-nifti.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.itk
- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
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
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- simpleitk
- vtk-dicom

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 6 packages failed to build:

- expliot
- expliot.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python313Packages.dipy
- python313Packages.dipy.dist

  :white_check_mark: 122 packages built:

- ants
- ezminc
- gdcm
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- otb
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.spyder-kernels
- python312Packages.spyder-kernels.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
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
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.spyder-kernels
- python313Packages.spyder-kernels.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- vtk-dicom

---
### `x86_64-darwin`

  :white_check_mark: 10 packages built:

- ants
- c3d
- elastix
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- python312Packages.gdcm
- python313Packages.gdcm
- vtk-dicom

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- ants
- gdcm
- itk (itk_5)
- itk_5_2
- octavePackages.dicom
- python312Packages.gdcm
- python313Packages.gdcm
- vtk-dicom

---

Error logs: `x86_64-linux`

python312Packages.dipy
<pre>[40/123] Generating 'dipy/tracking/vox2track.cpython-312-x86_64-linux-gnu.so.p/vox2track.c'
[41/123] Generating 'dipy/utils/tests/test_fast_numpy.cpython-312-x86_64-linux-gnu.so.p/test_fast_numpy.c'
[42/123] Generating 'dipy/align/sumsqdiff.cpython-312-x86_64-linux-gnu.so.p/sumsqdiff.c'
[43/123] Generating 'dipy/align/crosscorr.cpython-312-x86_64-linux-gnu.so.p/crosscorr.c'
[44/123] Generating 'dipy/core/interpolation.cpython-312-x86_64-linux-gnu.so.p/interpolation.c'
[45/123] Compiling C object dipy/segment/cythonutils.cpython-312-x86_64-linux-gnu.so.p/meson-generated_cythonutils.c.o
[46/123] Generating 'dipy/align/vector_fields.cpython-312-x86_64-linux-gnu.so.p/vector_fields.c'
[47/123] Compiling C object dipy/reconst/vec_val_sum.cpython-312-x86_64-linux-gnu.so.p/meson-generated_vec_val_sum.c.o
[48/123] Compiling C object dipy/reconst/eudx_direction_getter.cpython-312-x86_64-linux-gnu.so.p/meson-generated_eudx_direction_getter.c.o
[49/123] Compiling C object dipy/direction/probabilistic_direction_getter.cpython-312-x86_64-linux-gnu.so.p/meson-generated_probabilistic_direction_getter.c.o
[50/123] Compiling C object dipy/segment/clustering_algorithms.cpython-312-x86_64-linux-gnu.so.p/meson-generated_clustering_algorithms.c.o
[51/123] Compiling C object dipy/denoise/denspeed.cpython-312-x86_64-linux-gnu.so.p/meson-generated_denspeed.c.o
[52/123] Compiling C object dipy/direction/pmf.cpython-312-x86_64-linux-gnu.so.p/meson-generated_pmf.c.o
[53/123] Compiling C object dipy/denoise/nlmeans_block.cpython-312-x86_64-linux-gnu.so.p/meson-generated_nlmeans_block.c.o
[54/123] Compiling C object dipy/direction/bootstrap_direction_getter.cpython-312-x86_64-linux-gnu.so.p/meson-generated_bootstrap_direction_getter.c.o
[55/123] Compiling C object dipy/segment/metricspeed.cpython-312-x86_64-linux-gnu.so.p/meson-generated_metricspeed.c.o
[56/123] Compiling C object dipy/reconst/recspeed.cpython-312-x86_64-linux-gnu.so.p/meson-generated_recspeed.c.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.dipy
<pre>[24/123] Generating 'dipy/tracking/distances.cpython-313-x86_64-linux-gnu.so.p/distances.c'
[25/123] Generating 'dipy/tracking/stopping_criterion.cpython-313-x86_64-linux-gnu.so.p/stopping_criterion.c'
[26/123] Generating 'dipy/segment/metricspeed.cpython-313-x86_64-linux-gnu.so.p/metricspeed.c'
[27/123] Generating 'dipy/tracking/fbcmeasures.cpython-313-x86_64-linux-gnu.so.p/fbcmeasures.c'
[28/123] Generating 'dipy/denoise/denspeed.cpython-313-x86_64-linux-gnu.so.p/denspeed.c'
[29/123] Generating 'dipy/segment/clustering_algorithms.cpython-313-x86_64-linux-gnu.so.p/clustering_algorithms.c'
[30/123] Generating 'dipy/segment/featurespeed.cpython-313-x86_64-linux-gnu.so.p/featurespeed.c'
[31/123] Generating 'dipy/align/parzenhist.cpython-313-x86_64-linux-gnu.so.p/parzenhist.c'
[32/123] Generating 'dipy/reconst/quick_squash.cpython-313-x86_64-linux-gnu.so.p/quick_squash.c'
[33/123] Generating 'dipy/tracking/direction_getter.cpython-313-x86_64-linux-gnu.so.p/direction_getter.c'
[34/123] Generating 'dipy/tracking/localtrack.cpython-313-x86_64-linux-gnu.so.p/localtrack.c'
[35/123] Generating 'dipy/align/transforms.cpython-313-x86_64-linux-gnu.so.p/transforms.c'
[36/123] Generating 'dipy/align/expectmax.cpython-313-x86_64-linux-gnu.so.p/expectmax.c'
[37/123] Generating 'dipy/align/sumsqdiff.cpython-313-x86_64-linux-gnu.so.p/sumsqdiff.c'
[38/123] Generating 'dipy/core/interpolation.cpython-313-x86_64-linux-gnu.so.p/interpolation.c'
[39/123] Generating 'dipy/align/crosscorr.cpython-313-x86_64-linux-gnu.so.p/crosscorr.c'
[40/123] Generating 'dipy/align/vector_fields.cpython-313-x86_64-linux-gnu.so.p/vector_fields.c'
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

Error logs: `aarch64-linux`

python312Packages.dipy
<pre>FAILED: [code=1] dipy/denoise/enhancement_kernel.cpython-312-aarch64-linux-gnu.so.p/enhancement_kernel.c
/nix/store/id4fzmmrq507l5whx5r7l0mm451jqvkd-python3.12-cython-3.1.2/bin/cython -3 --fast-fail --warning-errors --output-file dipy/denoise/enhancement_kernel.cpython-312-aarch64-linux-gnu.so.p/enhancement_kernel.c --include-dir /build/source/.mesonpy-h50_x37e/dipy ../dipy/denoise/enhancement_kernel.pyx

Error compiling Cython file:
------------------------------------------------------------
...
        rng = np.random.default_rng()

        if isinstance(orientations, Sphere):
            # use the sphere defined by the user
            sphere = orientations
        elif isinstance(orientations, (int, long, float)):
                                            ^
------------------------------------------------------------

/build/source/dipy/denoise/enhancement_kernel.pyx:81:44: undeclared name not builtin: long
[47/123] Generating 'dipy/align/vector_fields.cpython-312-aarch64-linux-gnu.so.p/vector_fields.c'o[Knumpy.c.ogetter.c'er.c'
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.dipy
<pre>FAILED: [code=1] dipy/denoise/enhancement_kernel.cpython-313-aarch64-linux-gnu.so.p/enhancement_kernel.c
/nix/store/wd3yhixj91k40dqimdixdwy4k561lagw-python3.13-cython-3.1.2/bin/cython -3 --fast-fail --warning-errors --output-file dipy/denoise/enhancement_kernel.cpython-313-aarch64-linux-gnu.so.p/enhancement_kernel.c --include-dir /build/source/.mesonpy-7j9w8c1g/dipy ../dipy/denoise/enhancement_kernel.pyx

Error compiling Cython file:
------------------------------------------------------------
...
        rng = np.random.default_rng()

        if isinstance(orientations, Sphere):
            # use the sphere defined by the user
            sphere = orientations
        elif isinstance(orientations, (int, long, float)):
                                            ^
------------------------------------------------------------

/build/source/dipy/denoise/enhancement_kernel.pyx:81:44: undeclared name not builtin: long
[47/123] Generating 'dipy/align/vector_fields.cpython-313-aarch64-linux-gnu.so.p/vector_fields.c'o[Kgetter.c'ction_getter.c'[K
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
