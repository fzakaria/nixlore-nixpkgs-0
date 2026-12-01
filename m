From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: upstream allignment and add pkg to path
Date: Tue, 01 Dec 2026 04:20:19 +0000
Message-ID: <507414.c7300632123@nixpkgs.nixlore.dev>
In-Reply-To: <507414@nixpkgs.nixlore.dev>
References: <507414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507414#issuecomment-7300632123
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zer0-  Sadly you can not host the old v2 dashboard with the new version since they are not compatible. What does work, you can link your Netdata instance to a Netdata account and then expose it through your machine to brows your dashboards without the cloud dashboard https://learn.netdata.cloud/docs/netdata-agent/configuration/securing-agents/web-server-reference.

More info: https://www.netdata.cloud/blog/important-changes-to-the-netdata-agent-dashboard
