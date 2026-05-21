From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] maven: 3.9.12 -> 3.9.16
Date: Thu, 21 May 2026 19:34:41 +0000
Message-ID: <497416.c4512118636@nixpkgs.nixlore.dev>
In-Reply-To: <497416@nixpkgs.nixlore.dev>
References: <497416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497416#issuecomment-4512118636
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following should reduce the number of broken packages significantly:

* PR #522762 

It does not fix `fop`, but just reduces the number of dependent packages affected.
