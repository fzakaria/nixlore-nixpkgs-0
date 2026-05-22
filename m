From: "buggymcbugfix" <buggymcbugfix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.51.2 -> 3.53.1
Date: Fri, 22 May 2026 19:44:19 +0000
Message-ID: <519724.c4522226455@nixpkgs.nixlore.dev>
In-Reply-To: <519724@nixpkgs.nixlore.dev>
References: <519724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519724#issuecomment-4522226455
X-GitHub-Login: buggymcbugfix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I forgot to post this here: @infinisil kindly ran the build without (see below, left) and with this patch (right) and they both failed the same test case, indicating that the regression is unrelated to this patch.

I'll try to look into / bisect this failure, but not as part of this patch.

https://github.com/user-attachments/assets/290b8b50-afd3-42f5-a899-18bce8a6520c
