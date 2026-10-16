From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-08
Date: Fri, 16 Oct 2026 10:33:52 +0000
Message-ID: <571813.c6213573762@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813#issuecomment-6213573762
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another regression which I do not consider blocking:
- [ ] `dorion`: overridden webkit won't build anymore
  https://hydra.nixos.org/build/349265784
  dorion maintainers: @nyabinary @Aleksanaa @griffi-gh @getchoo  (not sure if it should be webkit maintainers instead here)

edit(thunze): also an issue on `master`, proposed fix is https://github.com/NixOS/nixpkgs/pull/572178
