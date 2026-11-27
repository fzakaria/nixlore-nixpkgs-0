From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cloup: 3.1.0 -> 4.0.0
Date: Fri, 27 Nov 2026 01:28:19 +0000
Message-ID: <592082.c7207314437@nixpkgs.nixlore.dev>
In-Reply-To: <592082@nixpkgs.nixlore.dev>
References: <592082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592082#issuecomment-7207314437
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The `librelane` failure probably comes from `or-tools` without the swig 4.5 fix (#592185, merged during your run). On current master, `librelane` builds with this PR (rebuilt locally on x86_64-linux, openroad tests included).
