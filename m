From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Sat, 26 Sep 2026 14:48:07 +0000
Message-ID: <563623.rc4111707934@nixpkgs.nixlore.dev>
In-Reply-To: <563623.rc4032519661@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev> <563623.rc4032519661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#discussion_r4111707934
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/ghidra-12.1.3.patch b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/ghidra-12.1.3.patch
> @@ -0,0 +1,32 @@
> [...]
> ++        @Override
> ++        public boolean canExportDomainObject(Class<? extends DomainObject> domainObjectClass) {
> ++                return Program.class.isAssignableFrom(domainObjectClass);
> ++        }
> ++
> +
> + 	@Override
> + 	public List<Option> getOptions(DomainObjectService domainObjectService) {

Thank you for upstreaming this change. They just cut a release so it should be possible to drop the patch and just bump the version now.
