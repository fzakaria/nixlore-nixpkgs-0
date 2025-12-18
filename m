From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 18:53:31 +0000
Message-ID: <471901.r3594464583@nixpkgs.nixlore.dev>
In-Reply-To: <471901@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#pullrequestreview-3594464583
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

could you update `doc/build-helpers/special/vm-tools.section.md` to reflect the changes? particularly the `#vm-tools-diskImageFuns-images` section.

maybe worth adding aliases like `ubuntuLatestx86_64` etc to the vmTools as a convenience, and using those in the docs to decrease the maintenance burden?
