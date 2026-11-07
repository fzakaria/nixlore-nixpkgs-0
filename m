From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediatomb: drop obsolete gerbera config entries
Date: Sat, 07 Nov 2026 17:59:34 +0000
Message-ID: <584242.c6711015333@nixpkgs.nixlore.dev>
In-Reply-To: <584242@nixpkgs.nixlore.dev>
References: <584242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584242#issuecomment-6711015333
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just read https://docs.gerbera.io/en/latest/config-generate.html

```
You can also run gerbera --create-config=sections to export only a relevant section. The output can be used to compare with the existing settings but not as a full configuration. The following sections are supported: Server, Ui, ExtendedRuntime, DynamicContainer, Database, Import, Mappings, Boxlayout, Transcoding. The pseudo section All is equivalent to stating no section at all.

The command line option --modules=Autoscan can be used to generate a from-file="autoscan.xml" for autoscan section allowing to put the autoscan config in a separate file.
```

seems like an update script could generate those sections and save it into nixpkgs to generate the config without hardcoding the sections. Maybe it is overengineering :'(
