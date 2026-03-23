From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Mon, 23 Mar 2026 15:54:26 +0000
Message-ID: <501463.r3991918415@nixpkgs.nixlore.dev>
In-Reply-To: <501463@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#pullrequestreview-3991918415
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the PR! This is one of the features that was wanted in the initial PR. Some comments here and there, but I think the overall structure is good. 

The only thing I'm not certain about is if the reading and writing of the config file might break some formatting/escaping. The test configs are small enough for it not to be an issue. Did you test it yourself with a larger configuration set?
