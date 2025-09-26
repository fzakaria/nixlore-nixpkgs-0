From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 26 Sep 2025 08:36:57 +0000
Message-ID: <444721.c3337381280@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3337381280
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of the low-level libraries:
`libxml2` is in a bad spot, i am trying to update it to 2.15.0 because maintaining a patch stack on 25.11 would be bad. See also https://github.com/NixOS/nixpkgs/pull/444599#issuecomment-3317725718.

`hdf5` has multiple CVE fixes pending a release, their release is planned for 2025-09-30, and should make it to the next staging cycle. The update will be a major version bump, i believe the first in hdf5 history. The breakage caused by that update is yet to be seen, but seeing as it is a major version bump i'd rather not try to backport that.
