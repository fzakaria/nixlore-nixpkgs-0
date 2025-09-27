From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-asssistant: Add extraConfig option to add arbitrary string to configuration.yaml
Date: Sat, 27 Sep 2025 21:33:55 +0000
Message-ID: <446513.c3342061423@nixpkgs.nixlore.dev>
In-Reply-To: <446513@nixpkgs.nixlore.dev>
References: <446513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446513#issuecomment-3342061423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
foo = "!include bar.yml"
```

will already be automatically unquoted to

```yaml
foo: !include bar.yml
```
