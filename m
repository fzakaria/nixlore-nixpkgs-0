From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Fri, 13 Nov 2026 19:06:33 +0000
Message-ID: <507233.c6862347244@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-6862347244
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I alledge this is you:

| x | `EnableDrDc` left in | `EnableDrDc` patched out |
| - | - | - |
| libopenh264 left alone | b) | works |
| libopenh264 updated | b) | works |

could you please post your `discord_asset_cache` contents? do you just _have_ the "wrong" openh264 (`libopenh264-2.5.1-linux64.7.so`) and don't need any patching there because of that? (_why?_)

```
➜ ls -lah ~/.config/discord/discord_asset_cache/openh264/
total 1,7M
drwxr-xr-x 2 willy users 4,0K 28. Okt 19:26 .
drwxr-xr-x 3 willy users 4,0K 22. Mär 2026  ..
-rw-r--r-- 1 willy users 1,7M 28. Okt 19:26 libopenh264-2.7.0-linux64.8.so
```

also, I interpret https://github.com/NixOS/nixpkgs/pull/581475 as "up-to-date discord doesn't need the hack anymore, but openasar does, because openasar is old"
