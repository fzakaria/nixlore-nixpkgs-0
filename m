From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 15:38:41 +0000
Message-ID: <567772.c5873380308@nixpkgs.nixlore.dev>
In-Reply-To: <567772@nixpkgs.nixlore.dev>
References: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772#issuecomment-5873380308
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bartoostveen I think this is up to you

While I do not hate reverting & dropping `_latest`, I have asked around at NixCon and the consensus seems like we shouldn't do the breaking change in this particular case and instead mark it as vulnerable (i.e., handle it like we did in this PR).

Sorry for causing such a mess and merging so quickly (did not want to postpone critical security patches), and hopefully we can reach a decision for the next stable cycle :)
