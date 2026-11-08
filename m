From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versitygw: 1.10.0 -> 1.11.0
Date: Sun, 08 Nov 2026 21:42:34 +0000
Message-ID: <585102.c6727518314@nixpkgs.nixlore.dev>
In-Reply-To: <585102@nixpkgs.nixlore.dev>
References: <585102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585102#issuecomment-6727518314
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585102`
Commit: `4d4f261c22f49d51e72cbfe21ac50197b471d86f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- versitygw

---

versitygw
<pre>Using sidecar directory for metadata: /build/TestPosixConditionalPutUnconditionalRacesidecar1828644506/002
Using sidecar directory for metadata: /build/TestPosixConditionalPutDistinctKeysConcurrentsidecar3005352668/002
Using sidecar directory for metadata: /build/TestPosixCompleteMultipartUploadIfNoneMatchRacesidecar1626435947/002
Using sidecar directory for metadata: /build/TestPosixCompleteMultipartUploadIfMatchRacesidecar2586608409/002
Using sidecar directory for metadata: /build/TestPosixConditionalCopyIfNoneMatchRacesidecar856714686/002
Using sidecar directory for metadata: /build/TestPosixConditionalCopyIfMatchRacesidecar79793778/002
Using sidecar directory for metadata: /build/TestPosixConditionalCopySequentialsidecar218985120/002
Using sidecar directory for metadata: /build/TestPosixConditionalPutFailureCleanupsidecar2035687550/002
Using sidecar directory for metadata: /build/TestRootDirIndependentOfWorkingDirectorysidecar1912884347/003
Bucket versioning enabled with directory: /build/TestVersioningDirIndependentOfWorkingDirectorysidecar3762280276/003
Using sidecar directory for metadata: /build/TestVersioningDirIndependentOfWorkingDirectorysidecar3762280276/004
Bucket versioning enabled with directory: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=false3542979293/004
Using sidecar directory for metadata: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=false3542979293/003
Bucket versioning enabled with directory: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=true675362971/004
Using sidecar directory for metadata: /build/TestRootEntriesThatAreNotBucketssidecarbucketlinks=true675362971/003
Bucket versioning enabled with directory: /build/TestVersioningDeleteMarkerStaleSidecarClearedOnSameKeyReupload2088589555/002/versions
Using sidecar directory for metadata: /build/TestVersioningDeleteMarkerStaleSidecarClearedOnSameKeyReupload2088589555/003/sidecar
FAIL
FAIL	github.com/versity/versitygw/backend/posix	0.936s
FAIL</pre>
