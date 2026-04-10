From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.6 -> 1.20.4
Date: Fri, 10 Apr 2026 11:43:23 +0000
Message-ID: <508497.r4089330030@nixpkgs.nixlore.dev>
In-Reply-To: <508497@nixpkgs.nixlore.dev>
References: <508497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508497#pullrequestreview-4089330030
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like Winetricks stopped working.

https://github.com/user-attachments/assets/29b37356-76d3-4dff-8494-ae9a51e9a4f3

Compared to 1.16.6.

https://github.com/user-attachments/assets/a86ac4e4-a4d6-42b0-b6f2-4c4aab87cdc0

Don't think it's an issue with the nix packaging, but probably an upstream one. Maybe an issue with the switch to steamrt3.

Otherwise, all functionality is there and the code looks good to me.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
