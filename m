From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Sun, 25 Oct 2026 23:40:06 +0000
Message-ID: <576414.c6405003364@nixpkgs.nixlore.dev>
In-Reply-To: <576414@nixpkgs.nixlore.dev>
References: <576414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576414#issuecomment-6405003364
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the broken shebang has already been fixed upstream (see https://github.com/intel/qatlib/issues/128, https://github.com/intel/QATzip/issues/143), and has also been bumped in ceph (see https://tracker.ceph.com/issues/81385, https://github.com/ceph/ceph/pull/72402) with pending backport (https://github.com/ceph/ceph/pull/73061).
