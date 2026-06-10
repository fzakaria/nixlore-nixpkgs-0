From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: preserve upstream binary name
Date: Wed, 10 Jun 2026 09:46:41 +0000
Message-ID: <529724.c4668768870@nixpkgs.nixlore.dev>
In-Reply-To: <529724@nixpkgs.nixlore.dev>
References: <529724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529724#issuecomment-4668768870
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The longer name is probably better since we have a some other packages that ship binaries called `agent`. We do the same for zed(editor) by using `zeditor` instead of `zed`. It's is even recommended by upstream.
Edit: There is also #530246 as an example of breakage due to duplicate binary names.
