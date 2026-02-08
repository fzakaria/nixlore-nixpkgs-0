From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: 2.6.13 -> 2.6.14
Date: Sun, 08 Feb 2026 09:18:28 +0000
Message-ID: <487896.r3769350874@nixpkgs.nixlore.dev>
In-Reply-To: <487896@nixpkgs.nixlore.dev>
References: <487896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487896#pullrequestreview-3769350874
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/8859bc8f420564ce7634deeb8da4e53af62a0458/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`:

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*already done by @r-ryantm, see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] `nixosTests.pam-oath-login` still builds/passes
- [x] `oathtool` command-line tool generates correct codes (I just used it to log in to GitHub)

##### Possible improvements

The package has no license. I guess it would be gpl3+.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
