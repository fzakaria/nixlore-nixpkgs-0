From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Wed, 25 Feb 2026 16:19:07 +0000
Message-ID: <489592.r3855213450@nixpkgs.nixlore.dev>
In-Reply-To: <489592@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#pullrequestreview-3855213450
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

opensfm is not friendlly to distro package manager, these vendored patches won't be acceptted by upstream, and make it hard to further upgrade opensfm later. 

The best practice is to contribute to opensfm to be compatible with both system pybind11/glog/gtest and vendored one. However, this is beyond the work of both upstream and we distro maintainer.
