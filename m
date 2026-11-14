From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Sat, 14 Nov 2026 19:59:56 +0000
Message-ID: <587740.c6883390361@nixpkgs.nixlore.dev>
In-Reply-To: <587740@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#issuecomment-6883390361
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it's wrong hash everywhere :sweat_smile:

sha256-G0Joi6zzwO9E3R/GhA6f6db50jkf67g1xqjdn8OV+FA= on x86_64-linux
sha256-7my9bq8cOSAQV56nIM02eQufK2qUnNKyC1os/rtnWDc= on aarch64-linux
sha256-lLyeezt4QK2ivev/jVd+oJkKhESb0j+tySE/AS4lrDA= on aarch64-darwin

So the patch is no longer enough.
