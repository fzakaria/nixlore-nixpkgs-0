From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.31pre20250712_b1245123 -> 2.32pre20250919_07b96c1d
Date: Thu, 18 Sep 2025 20:39:23 +0000
Message-ID: <444089.c3309641554@nixpkgs.nixlore.dev>
In-Reply-To: <444089@nixpkgs.nixlore.dev>
References: <444089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444089#issuecomment-3309641554
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should refactor the version. The right version by Nixpkgs current standards would be `2.32.0-unstable-2025-09-18`. The somewhat awkward test in the functional tests derivation (`lib.versions.majorMinor`) is also due to this "version" not evaluating correctly.
