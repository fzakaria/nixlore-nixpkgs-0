From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: teamspeak6-client
Date: Tue, 02 Jun 2026 18:46:37 +0000
Message-ID: <523080.c4605984073@nixpkgs.nixlore.dev>
In-Reply-To: <523080@nixpkgs.nixlore.dev>
References: <523080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523080#issuecomment-4605984073
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream probably fixed it, it works for me:

```console
❯ nix build github:NixOS/nixpkgs/0969ea1336afe08007d6a5cf792336539a438e9e#teamspeak6-client.src --rebuild
teamspeak-client.tar.gz> structuredAttrs is enabled
teamspeak-client.tar.gz> trying https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta4/teamspeak-client.tar.gz
teamspeak-client.tar.gz>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
teamspeak-client.tar.gz>                                  Dload  Upload  Total   Spent   Left   Speed
teamspeak-client.tar.gz> 100 196.1M 100 196.1M   0      0  9.92M      0   00:19   00:19          9.75M
```
Feel free to reopen or comment if this comes up again.
