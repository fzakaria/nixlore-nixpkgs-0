From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: 1.5.5 -> 1.5.7
Date: Tue, 30 Dec 2025 11:27:11 +0000
Message-ID: <470187.c3699076617@nixpkgs.nixlore.dev>
In-Reply-To: <470187@nixpkgs.nixlore.dev>
References: <470187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470187#issuecomment-3699076617
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks build.

```
go: inconsistent vendoring in /build/source:
        github.com/carapace-sh/carapace@v1.10.3: is explicitly required in go.mod, but not marked as explicit in vendor/mo>
        github.com/carapace-sh/carapace-bridge@v1.4.10: is explicitly required in go.mod, but not marked as explicit in ve>
        github.com/carapace-sh/carapace-selfupdate@v0.0.10: is explicitly required in go.mod, but not marked as explicit i>
        github.com/carapace-sh/carapace-shlex@v1.1.1: is explicitly required in go.mod, but not marked as explicit in vend>
        github.com/carapace-sh/carapace-spec@v1.4.1: is explicitly required in go.mod, but not marked as explicit in vendo>
        github.com/pelletier/go-toml@v1.9.5: is explicitly required in go.mod, but not marked as explicit in vendor/module>
        github.com/spf13/cobra@v1.9.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/spf13/pflag@v1.0.9: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/mod@v0.27.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        gopkg.in/ini.v1@v1.67.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        gopkg.in/yaml.v3@v3.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/inconshreveable/mousetrap@v1.1.0: is explicitly required in go.mod, but not marked as explicit in vendo>
        github.com/kevinburke/ssh_config@v1.4.0: is explicitly required in go.mod, but not marked as explicit in vendor/mo>
        github.com/stretchr/testify@v1.8.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules>
        github.com/spf13/pflag: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        github.com/kevinburke/ssh_config: is replaced in go.mod, but not marked as replaced in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
```
