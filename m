From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: drop
Date: Tue, 24 Feb 2026 22:02:54 +0000
Message-ID: <493796.c3954979203@nixpkgs.nixlore.dev>
In-Reply-To: <493796@nixpkgs.nixlore.dev>
References: <493796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493796#issuecomment-3954979203
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just looking at [GitHub Search](https://github.com/search?q=language%3Anix+-path%3Apkgs%2Fby-name+helvum+-path%3Apkgs%2Fapplications%2Faudio&type=code) there are over 100 consumers.

While we don't have strict rules when it comes to removing packages, I still don't think we should keep a package around that

- Didn't have any relevant upstream activity for more than 2 years
- Was explicitly marked as unmaintained
- Is potentially vulnerable (although to be fair, I haven't checked that the referenced vuln applies here)
