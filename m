From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versitygw: 1.9.0 -> 1.10.0
Date: Mon, 26 Oct 2026 03:19:47 +0000
Message-ID: <579066.c6407462561@nixpkgs.nixlore.dev>
In-Reply-To: <579066@nixpkgs.nixlore.dev>
References: <579066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579066#issuecomment-6407462561
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579066`
Commit: `b406932d1b28b6406c267e128f844337eed81fd8`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- versitygw

---

versitygw
<pre>Using sidecar directory for metadata: /build/TestPosixConditionalPutUnconditionalRacesidecar1815110719/002
Using sidecar directory for metadata: /build/TestPosixConditionalPutDistinctKeysConcurrentsidecar1716724108/002
Using sidecar directory for metadata: /build/TestPosixCompleteMultipartUploadIfNoneMatchRacesidecar2182159881/002
Using sidecar directory for metadata: /build/TestPosixCompleteMultipartUploadIfMatchRacesidecar746950923/002
Using sidecar directory for metadata: /build/TestPosixConditionalCopyIfNoneMatchRacesidecar3006252557/002
Using sidecar directory for metadata: /build/TestPosixConditionalCopyIfMatchRacesidecar2798053617/002
Using sidecar directory for metadata: /build/TestPosixConditionalCopySequentialsidecar101227163/002
Using sidecar directory for metadata: /build/TestPosixConditionalPutFailureCleanupsidecar4206884520/002
Using sidecar directory for metadata: /build/TestRootDirIndependentOfWorkingDirectorysidecar569695620/003
Bucket versioning enabled with directory: /build/TestVersioningDirIndependentOfWorkingDirectorysidecar814060894/003
Using sidecar directory for metadata: /build/TestVersioningDirIndependentOfWorkingDirectorysidecar814060894/004
Bucket versioning enabled with directory: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=false2671306707/004
Using sidecar directory for metadata: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=false2671306707/003
Bucket versioning enabled with directory: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=true1175840701/004
Using sidecar directory for metadata: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=true1175840701/003
Bucket versioning enabled with directory: /build/TestVersioningDeleteMarkerStaleSidecarClearedOnSameKeyReupload1428780932/002/versions
Using sidecar directory for metadata: /build/TestVersioningDeleteMarkerStaleSidecarClearedOnSameKeyReupload1428780932/003/sidecar
FAIL
FAIL	github.com/versity/versitygw/backend/posix	1.138s
FAIL</pre>
