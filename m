From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: disable auto-update by default
Date: Sun, 16 Nov 2025 15:58:32 +0000
Message-ID: <462263.c3538897082@nixpkgs.nixlore.dev>
In-Reply-To: <462263@nixpkgs.nixlore.dev>
References: <462263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462263#issuecomment-3538897082
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM though I'd prefer substituteInPlace instead

That isn't a trivial sed command. If you use patch, you may have to periodically update it because the settings schema is a list
