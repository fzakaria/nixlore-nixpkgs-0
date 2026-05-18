From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Mon, 18 May 2026 19:08:29 +0000
Message-ID: <495731.c4481034370@nixpkgs.nixlore.dev>
In-Reply-To: <495731@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#issuecomment-4481034370
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched back to using preStart and install since tmpfiles wasn't copying new changes when the file already existed. There doesn't seem to be a way to solve this with tmpfiles when reading through tmpfiles.d(5)
