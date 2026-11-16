From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for hardware and device daemons
Date: Mon, 16 Nov 2026 10:50:05 +0000
Message-ID: <569816.r5918754504@nixpkgs.nixlore.dev>
In-Reply-To: <569816@nixpkgs.nixlore.dev>
References: <569816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569816#pullrequestreview-5918754504
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked that the only place systemd was used before in the packages was buildInputs and thus changing it to systemdLibs is not dangerous.

If you address the merge conflict, this is good to go.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
