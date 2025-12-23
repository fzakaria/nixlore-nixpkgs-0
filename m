From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pomegranate: correct src.version
Date: Tue, 23 Dec 2025 02:43:54 +0000
Message-ID: <473336.c3684847905@nixpkgs.nixlore.dev>
In-Reply-To: <473336@nixpkgs.nixlore.dev>
References: <473336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473336#issuecomment-3684847905
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473336
- Attribute: `python3Packages.pomegranate`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pomegranate.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/ipmjdrlq9hd20363rbjrwalr7s5i2zpj-source.drv
building '/nix/store/ipmjdrlq9hd20363rbjrwalr7s5i2zpj-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/jmschrei/pomegranate/archive/refs/tags/v1.1.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 21867k   0 21867k   0     0 13961k     0  --:--:--  0:00:01 --:--:-- 20318k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.pomegranate'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-pomegranate>   /build/source/tests/test_gmm.py:596: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_gmm.py::test_masked_summarize
python3.13-pomegranate>   /build/source/tests/test_gmm.py:634: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_gmm.py::test_masked_from_summaries
python3.13-pomegranate>   /build/source/tests/test_gmm.py:650: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_gmm.py::test_masked_fit
python3.13-pomegranate>   /build/source/tests/test_gmm.py:673: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_gmm.py::test_masked_fit
python3.13-pomegranate>   /build/source/tests/test_gmm.py:710: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_masked = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_kmeans.py::test_masked_distances
python3.13-pomegranate> tests/test_kmeans.py::test_masked_summarize
python3.13-pomegranate> tests/test_kmeans.py::test_masked_from_summaries
python3.13-pomegranate> tests/test_kmeans.py::test_masked_fit
python3.13-pomegranate>   /build/source/tests/test_kmeans.py:58: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     return torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_kmeans.py::test_masked_distances
python3.13-pomegranate>   /build/source/tests/test_kmeans.py:381: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_kmeans.py::test_masked_summarize
python3.13-pomegranate>   /build/source/tests/test_kmeans.py:415: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_kmeans.py::test_masked_summarize
python3.13-pomegranate>   /nix/store/hgzy0a150mr4f3m3vbsb6wmnc7rwby7n-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/masked/maskedtensor/_ops_refs.py:350: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     return MaskedTensor(func(_get_data(args[0])), _maybe_get_mask(args[0]))
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_kmeans.py::test_masked_from_summaries
python3.13-pomegranate>   /build/source/tests/test_kmeans.py:430: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_kmeans.py::test_masked_fit
python3.13-pomegranate>   /build/source/tests/test_kmeans.py:455: UserWarning: The PyTorch API of MaskedTensors is in prototype stage and will change in the near future. Please open a Github issue for features requests and see our documentation on the torch.masked module for further information about the project.
python3.13-pomegranate>     X_ = torch.masked.MaskedTensor(X, mask=mask)
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_emission_matrix_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_probability_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_log_probability_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_predict_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_predict_proba_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_predict_log_proba_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:71: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_summarize_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:244: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_gmm_fit_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:281: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_emission_matrix_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:345: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_forward_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_backward_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_forward_backward_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_summarize_raises
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_fit_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:299: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_probability_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:494: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_log_probability_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:519: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_predict_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:544: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_predict_proba_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:591: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> tests/test_semisupervised.py::test_hmm_predict_log_proba_raises
python3.13-pomegranate>   /build/source/tests/test_semisupervised.py:638: DeprecationWarning: __array__ implementation doesn't accept a copy keyword, so passing copy=False failed. __array__ must implement 'dtype' and 'copy' keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
python3.13-pomegranate>     priors = numpy.array(priors, dtype='float32')[None, :, :]
python3.13-pomegranate> 
python3.13-pomegranate> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.13-pomegranate> ============== 828 passed, 21 deselected, 523 warnings in 18.51s ===============
python3.13-pomegranate> Finished executing pytestCheckPhase
python3.13-pomegranate> Running phase: pytestcachePhase
python3.13-pomegranate> Running phase: pytestRemoveBytecodePhase
```
