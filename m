From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: mark broken
Date: Sun, 15 Mar 2026 15:20:53 +0000
Message-ID: <443806.c4063213737@nixpkgs.nixlore.dev>
In-Reply-To: <443806@nixpkgs.nixlore.dev>
References: <443806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443806#issuecomment-4063213737
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t remember what the issues were, unfortunately; just that it had an old version and that a naive bump didn’t work. I only arrived at this package from work on the CMake 4 bump :)

@emilazy all seems fixed https://github.com/canokeys/canokey-qemu/pull/9, warning switch of upstream maintainer to @Harry-Chen

Can you do a testing PR to build on top of latest nixpkgs with newer canokey-qemu using latest qemu-core in an attempt to revert this "broken" PR here?
