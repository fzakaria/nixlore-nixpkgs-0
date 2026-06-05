From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mo-viewer: init at 1.6.1
Date: Fri, 05 Jun 2026 14:20:21 +0000
Message-ID: <528423.c4632564482@nixpkgs.nixlore.dev>
In-Reply-To: <528423@nixpkgs.nixlore.dev>
References: <528423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528423#issuecomment-4632564482
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528423`
Commit: [`20d5946303c6fb3f4332fcff8fe7acfe15a67077`](https://github.com/NixOS/nixpkgs/commit/20d5946303c6fb3f4332fcff8fe7acfe15a67077) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20d5946303c6fb3f4332fcff8fe7acfe15a67077..pull/528423/head))
Merge: [`2ccb7022b3a2459b01bf2554477c55d100ec73aa`](https://github.com/NixOS/nixpkgs/commit/2ccb7022b3a2459b01bf2554477c55d100ec73aa)

Logs: https://github.com/ryota2357/nixpkgs-review-gha/actions/runs/27019853627

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mo-viewer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mo-viewer

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mo-viewer

---

mo-viewer
<pre>    server_test.go:1723: timed out waiting for stale files to be removed
2026/06/05 14:19:45 WARN failed to watch file path=/nix/build/nix-6037-2032855682/TestWatchedFile_RetainedAfterAtomicSaveRewrite3764321822/001/foo.md error=&quot;fsnotify: add /nix/build/nix-6037-2032855682/TestWatchedFile_RetainedAfterAtomicSaveRewrite3764321822/001/foo.md: FSEventStreamStart failed&quot;
2026/06/05 14:19:45 INFO file added path=/nix/build/nix-6037-2032855682/TestWatchedFile_RetainedAfterAtomicSaveRewrite3764321822/001/foo.md group=default id=094e50c5
2026/06/05 14:19:45 WARN failed to watch directory path=/nix/build/nix-6037-2032855682/TestWatchedFile_RetainedAfterAtomicSaveRewrite3764321822/001 error=&quot;fsnotify: add /nix/build/nix-6037-2032855682/TestWatchedFile_RetainedAfterAtomicSaveRewrite3764321822/001: FSEventStreamStart failed&quot;
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestAddFile_ExtractsTitle1347664438/001/doc.md group=default id=82d26941
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestAddFile_NoHeading2271789884/001/doc.md group=default id=134a1896
2026/06/05 14:19:47 INFO uploaded file added name=note.md group=default id=u0a6faf6
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestNotifyFileChangedByPath_UpdatesTitle2536526045/001/evolving.md group=default id=4154f0ac
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestHandleGroups_IncludesTitle1921026416/001/titled.md group=default id=30e39f00
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestHandleFileContent_RemovesEntryWhenFileMissing2295164914/001/ghost.md group=default id=5cab9449
2026/06/05 14:19:47 INFO file removed path=/nix/build/nix-6037-2032855682/TestHandleFileContent_RemovesEntryWhenFileMissing2295164914/001/ghost.md id=5cab9449 group=default
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups2710451733/001/shared.md group=default id=f990c43c
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups2710451733/001/shared.md group=other id=f990c43c
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups2710451733/001/other.md group=other id=74a69173
2026/06/05 14:19:47 INFO file removed path=/nix/build/nix-6037-2032855682/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups2710451733/001/shared.md id=f990c43c group=default
2026/06/05 14:19:47 INFO file removed path=/nix/build/nix-6037-2032855682/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups2710451733/001/shared.md id=f990c43c group=other
2026/06/05 14:19:47 INFO file added path=/nix/build/nix-6037-2032855682/TestHandleOpenFile_PercentEncodedNonASCII3837027147/001/日本語ファイル.md group=default id=647ae0ed
FAIL
FAIL	github.com/k1LoW/mo/internal/server	11.398s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mo-viewer

---

mo-viewer
<pre>    server_test.go:1723: timed out waiting for stale files to be removed
2026/06/05 14:16:47 WARN failed to watch file path=/nix/build/nix-5839-1697599939/TestWatchedFile_RetainedAfterAtomicSaveRewrite3374905339/001/foo.md error=&quot;fsnotify: add /nix/build/nix-5839-1697599939/TestWatchedFile_RetainedAfterAtomicSaveRewrite3374905339/001/foo.md: FSEventStreamStart failed&quot;
2026/06/05 14:16:47 INFO file added path=/nix/build/nix-5839-1697599939/TestWatchedFile_RetainedAfterAtomicSaveRewrite3374905339/001/foo.md group=default id=b254fca2
2026/06/05 14:16:47 WARN failed to watch directory path=/nix/build/nix-5839-1697599939/TestWatchedFile_RetainedAfterAtomicSaveRewrite3374905339/001 error=&quot;fsnotify: add /nix/build/nix-5839-1697599939/TestWatchedFile_RetainedAfterAtomicSaveRewrite3374905339/001: FSEventStreamStart failed&quot;
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestAddFile_ExtractsTitle301455093/001/doc.md group=default id=63172594
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestAddFile_NoHeading2851523321/001/doc.md group=default id=88efcae2
2026/06/05 14:16:49 INFO uploaded file added name=note.md group=default id=u0a6faf6
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestNotifyFileChangedByPath_UpdatesTitle3261137548/001/evolving.md group=default id=b81dbfe7
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestHandleGroups_IncludesTitle297498722/001/titled.md group=default id=a682717d
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestHandleFileContent_RemovesEntryWhenFileMissing4135783720/001/ghost.md group=default id=582fa3c1
2026/06/05 14:16:49 INFO file removed path=/nix/build/nix-5839-1697599939/TestHandleFileContent_RemovesEntryWhenFileMissing4135783720/001/ghost.md id=582fa3c1 group=default
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups3307737179/001/shared.md group=default id=cfc9049e
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups3307737179/001/shared.md group=other id=cfc9049e
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups3307737179/001/other.md group=other id=50383b06
2026/06/05 14:16:49 INFO file removed path=/nix/build/nix-5839-1697599939/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups3307737179/001/shared.md id=cfc9049e group=other
2026/06/05 14:16:49 INFO file removed path=/nix/build/nix-5839-1697599939/TestRemoveFilesByPath_RemovesAcrossGroupsAndCleansEmptyGroups3307737179/001/shared.md id=cfc9049e group=default
2026/06/05 14:16:49 INFO file added path=/nix/build/nix-5839-1697599939/TestHandleOpenFile_PercentEncodedNonASCII3661777847/001/日本語ファイル.md group=default id=3fdaf510
FAIL
FAIL	github.com/k1LoW/mo/internal/server	10.363s
FAIL</pre>
