From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasr: fix build with gcc15
Date: Fri, 24 Apr 2026 11:32:59 +0000
Message-ID: <511186.r4170073232@nixpkgs.nixlore.dev>
In-Reply-To: <511186@nixpkgs.nixlore.dev>
References: <511186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511186#pullrequestreview-4170073232
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some changes required to ensure that `eflite` isn't needed on path. Otherwise, looks good, and speech synthesis works well for me. With it requiring multiple backends, could possibly be configured with switches to add files to the path, can change as you see fit.
