From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anycubic-slicer-next: init at 1.3.7171
Date: Mon, 27 Apr 2026 00:24:06 +0000
Message-ID: <494066.r4177685539@nixpkgs.nixlore.dev>
In-Reply-To: <494066@nixpkgs.nixlore.dev>
References: <494066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494066#pullrequestreview-4177685539
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why is this first autoPatchElf'd and then fhsenv wrapped? If there is a specific reason, please document it in code. Otherwise, choose one – preferably the former.

Also document any default phase overrides; it is not obvious to me why that's necessary.

The company not honouring the AGPLv3 is extremely shitty but a matter between each licensee and the company. The license stays AGPLv3.

I see that the maintainers field is empty. If you're not going to maintain this going forward, that's totally fine but we're not going to merge code that's already unmaintained. Mark this as a draft in that case.
