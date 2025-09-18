From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: avoid builtin libraries where possible
Date: Thu, 18 Sep 2025 18:47:34 +0000
Message-ID: <444063.c3309114722@nixpkgs.nixlore.dev>
In-Reply-To: <444063@nixpkgs.nixlore.dev>
References: <444063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444063#issuecomment-3309114722
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit worried about:

> System-provided icu4c or harfbuzz cause known issues for GDExtension

I'm not sure if this is going to be a practical problem with how things are linked in nixpkgs.  Maybe I'll try to make a test for it.
