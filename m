From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix cmake files generation
Date: Thu, 08 Jan 2026 08:24:57 +0000
Message-ID: <477258.c3722757632@nixpkgs.nixlore.dev>
In-Reply-To: <477258@nixpkgs.nixlore.dev>
References: <477258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477258#issuecomment-3722757632
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you actually test this? I looked at the generated cmake files, and they still do not differentiate between multiple outputs for headers and binary libraries.
