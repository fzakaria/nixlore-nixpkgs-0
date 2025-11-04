From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: `espanso edit` cannot open the editor
Date: Tue, 04 Nov 2025 18:04:05 +0000
Message-ID: <456646.c3487399021@nixpkgs.nixlore.dev>
In-Reply-To: <456646@nixpkgs.nixlore.dev>
References: <456646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456646#issuecomment-3487399021
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`espanso edit` works fine for me. Based on your error message, you possibly don't have your `EDITOR` set correctly or `vim` is not on your path.

Try something like:

```
$ nix-shell -p vim --command 'espanso edit'
```
