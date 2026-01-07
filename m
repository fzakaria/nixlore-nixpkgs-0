From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual: 6.11.0 -> 7.0.0
Date: Wed, 07 Jan 2026 12:36:40 +0000
Message-ID: <477716.r3634664633@nixpkgs.nixlore.dev>
In-Reply-To: <477716@nixpkgs.nixlore.dev>
References: <477716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477716#pullrequestreview-3634664633
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `python313Packages.textual-textarea` and therefore `harlequin`.
```console
       > Checking runtime dependencies for textual_textarea-0.17.2-py3-none-any.whl
       >   - textual<7,>=6.4.0 not satisfied by version 7.0.0
```
