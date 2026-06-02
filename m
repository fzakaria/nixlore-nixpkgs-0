From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 12:42:01 +0000
Message-ID: <526088.c4602476161@nixpkgs.nixlore.dev>
In-Reply-To: <526088@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#issuecomment-4602476161
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there, thanks for the review. I will try to address some of the low hanging comments later. 
The consensus that I got in the last few months while working on `nixpkgs` is that devendoring dependencies is the best idea instead of using the ones provided by the package. This can lead to breakages due to some incompatibility but it’s very rare. We can easily fix those by just patching out the incompatibilities, if any occur at all. I don't think the patching add a lot of complexity either. If an update breaks something we can simply rebase them. I’d love to hear the opinions of others. Some packages do use vendored dependencies, but that is usually only done if there are some blatant incompatibilities. That isn't the case here though.
