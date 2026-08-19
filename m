From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 12:40:30 +0000
Message-ID: <530025.r4971772153@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#pullrequestreview-4971772153
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this PR, I only have minor comments.

The fact that NetBox is this annoying to upgrade between breaking versions really tells me that we should drop multi-versioning NetBox, and only have the one `pkgs.netbox`. When I have time I'll open a PR for that.
