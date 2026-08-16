From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sane-airscan`: `libsane-airscan.so.1` No such file or directory
Date: Sun, 16 Aug 2026 10:55:22 +0000
Message-ID: <551744.c5307083881@nixpkgs.nixlore.dev>
In-Reply-To: <551744@nixpkgs.nixlore.dev>
References: <551744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551744#issuecomment-5307083881
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that LD_LIBRARY_PATH is empty means either the configuration was never applied. Have you tried logging out/in or a reboot?
