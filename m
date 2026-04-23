From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_mesa_25.2.6_=E2=86=92_25.3.6?=
Date: Thu, 23 Apr 2026 08:30:39 +0000
Message-ID: <512226.c4302917465@nixpkgs.nixlore.dev>
In-Reply-To: <512226@nixpkgs.nixlore.dev>
References: <512226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512226#issuecomment-4302917465
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I erroneously assumed semantic versioning when I opened this request but looking at that release page it looks like I should have requested the latest 25.2.x rather than 25.3.x, since I didn't expect an increase in the stable branch (X.Y for mesa, not just X) to be accepted as a request.

Yes, Mesa version numbers are not following semantic versioning. It is `<release year>.<release counter for release year>.<patch version counter>`. There is no semantic difference between 25.2->25.3 and 25.3->26.0. From an API perspective probably most of their releases would count as minor releases in semantic versioning, but changes in the drivers can break applications.
