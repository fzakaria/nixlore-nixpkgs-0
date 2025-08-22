From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Fri, 22 Aug 2025 10:06:17 +0000
Message-ID: <435641.c3213823797@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-3213823797
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp 
I completely agree with you that the changes are major and need to be considered very carefully. 

I created this PR for two reasons: 

1. I think #435270 has a point regarding the ability to use PQC. 
2. GnuPG version 2.4.8 will be end of life by this time next year, and upstream recommends using the 2.5 version on newer systems. https://lists.gnupg.org/pipermail/gnupg-announce/2025q3/000496.html

 I'm fine with letting this sit until a conclusion on the implementation of PQC is reached.
