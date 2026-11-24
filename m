From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Tue, 24 Nov 2026 03:36:08 +0000
Message-ID: <570639.c7121249785@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-7121249785
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For follow-up this made it in 6.18.65 (and various other older stable branches, from 5.10 to 6.18)

I'm now getting asked why did I just fix the check instead of backporting the full layout section handling feature, so implementation details might change again in future versions if maintainers prefer to rework it that way, but build shouldn't break again (hopefully, for this specific problem at least)

Thanks again for the report and offering to bisect!
