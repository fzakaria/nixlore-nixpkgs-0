From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: show failing tests
Date: Tue, 02 Dec 2025 09:08:19 +0000
Message-ID: <466952.c3600979633@nixpkgs.nixlore.dev>
In-Reply-To: <466952@nixpkgs.nixlore.dev>
References: <466952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466952#issuecomment-3600979633
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466952 -p adios2.tests.withCheck`
Commit: [`248a5e640f75a6002e1871970aed822b73200484`](https://github.com/NixOS/nixpkgs/commit/248a5e640f75a6002e1871970aed822b73200484) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/248a5e640f75a6002e1871970aed822b73200484..pull/466952/head))
Merge: [`5b8e45bdf2e7a636660761e4e1ff8cff572f1175`](https://github.com/NixOS/nixpkgs/commit/5b8e45bdf2e7a636660761e4e1ff8cff572f1175)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/19838111541

---
### `x86_64-linux`

  :x: 1 package failed to build:

- adios2.tests.withCheck

---

Error logs: `x86_64-linux`

adios2.tests.withCheck
<pre>          Start 1955: Install.CMake.EncryptionOperator
1955/1959 Test #1955: Install.CMake.EncryptionOperator ........................................................................   Passed    2.34 sec
          Start 1956: Install.CMake.CatalystEnginePlugin
1956/1959 Test #1956: Install.CMake.CatalystEnginePlugin ......................................................................   Passed    2.09 sec
          Start 1957: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read1D8.MPI
1957/1959 Test #1957: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read1D8.MPI .................................................   Passed    1.55 sec
          Start 1958: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D2x4.MPI
1958/1959 Test #1958: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D2x4.MPI ...............................................   Passed    1.57 sec
          Start 1959: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D4x2.MPI
1959/1959 Test #1959: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D4x2.MPI ...............................................   Passed    1.56 sec

99% tests passed, 3 tests failed out of 1959

Total Test time (real) = 3077.35 sec

The following tests FAILED:
	1003 - Engine.BP.BPJoinedArray.MultiBlock.BP4.MPI (Failed)
	1005 - Engine.BP.BPJoinedArray.MultiBlock.BP5.MPI (Failed)
	1770 - Bindings.Fortran.BPWriteReadHeatMap6D.MPI (Failed)
Errors while running CTest</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- adios2.tests.withCheck

---

Error logs: `aarch64-linux`

adios2.tests.withCheck
<pre>          Start 1955: Install.CMake.EncryptionOperator
1955/1959 Test #1955: Install.CMake.EncryptionOperator ........................................................................   Passed    1.93 sec
          Start 1956: Install.CMake.CatalystEnginePlugin
1956/1959 Test #1956: Install.CMake.CatalystEnginePlugin ......................................................................   Passed    1.94 sec
          Start 1957: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read1D8.MPI
1957/1959 Test #1957: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read1D8.MPI .................................................   Passed    0.41 sec
          Start 1958: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D2x4.MPI
1958/1959 Test #1958: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D2x4.MPI ...............................................   Passed    0.40 sec
          Start 1959: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D4x2.MPI
1959/1959 Test #1959: Util.H5VOL.H5VolWriteReadTest.H5VolWriteHDF5Read2D4x2.MPI ...............................................   Passed    0.40 sec

99% tests passed, 3 tests failed out of 1959

Total Test time (real) = 1619.76 sec

The following tests FAILED:
	1003 - Engine.BP.BPJoinedArray.MultiBlock.BP4.MPI (Failed)
	1005 - Engine.BP.BPJoinedArray.MultiBlock.BP5.MPI (Failed)
	1770 - Bindings.Fortran.BPWriteReadHeatMap6D.MPI (Failed)
Errors while running CTest</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- adios2.tests.withCheck

---

Error logs: `x86_64-darwin`

adios2.tests.withCheck
<pre>	1740 - Staging.2x1ZeroDataVar.FS.BB.FileStream (Failed)
	1741 - Staging.2x1ZeroDataR64.FS.BB.FileStream (Failed)
	1742 - Staging.2x1.SharedNothing.FS.BB.FileStream (Failed)
	1743 - Staging.2x1.SharedIO.FS.BB.FileStream (Failed)
	1744 - Staging.2x1.SharedNothingSync.FS.BB.FileStream (Failed)
	1745 - Staging.2x1.SharedIOSync.FS.BB.FileStream (Failed)
	1746 - Staging.2x1.SharedVarSync.FS.BB.FileStream (Failed)
	1747 - Staging.3x5EarlyExit.FS.BB.FileStream (Failed)
	1770 - Bindings.Fortran.BPWriteReadHeatMap6D.MPI (Failed)
	1907 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.Run (Failed)
	1908 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.WriteDump (Not Run)
	1909 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.ReadDump (Not Run)
	1910 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.WriteValidate (Not Run)
	1911 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.ReadValidate (Not Run)
	1913 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.Run (Failed)
	1914 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.WriteDump (Not Run)
	1915 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.ReadDump (Not Run)
	1916 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.WriteValidate (Not Run)
	1917 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.ReadValidate (Not Run)
Errors while running CTest</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- adios2.tests.withCheck

---

Error logs: `aarch64-darwin`

adios2.tests.withCheck
<pre>	1740 - Staging.2x1ZeroDataVar.FS.BB.FileStream (Failed)
	1741 - Staging.2x1ZeroDataR64.FS.BB.FileStream (Failed)
	1742 - Staging.2x1.SharedNothing.FS.BB.FileStream (Failed)
	1743 - Staging.2x1.SharedIO.FS.BB.FileStream (Failed)
	1744 - Staging.2x1.SharedNothingSync.FS.BB.FileStream (Failed)
	1745 - Staging.2x1.SharedIOSync.FS.BB.FileStream (Failed)
	1746 - Staging.2x1.SharedVarSync.FS.BB.FileStream (Failed)
	1747 - Staging.3x5EarlyExit.FS.BB.FileStream (Failed)
	1770 - Bindings.Fortran.BPWriteReadHeatMap6D.MPI (Failed)
	1907 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.Run (Failed)
	1908 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.WriteDump (Not Run)
	1909 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.ReadDump (Not Run)
	1910 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.WriteValidate (Not Run)
	1911 - Utils.IOTest.BurstBuffer.1to1.BP4.Stream.ReadValidate (Not Run)
	1913 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.Run (Failed)
	1914 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.WriteDump (Not Run)
	1915 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.ReadDump (Not Run)
	1916 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.WriteValidate (Not Run)
	1917 - Utils.IOTest.BurstBuffer.3to1.BP4.Stream.ReadValidate (Not Run)
Errors while running CTest</pre>
