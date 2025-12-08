From: "wenbin-liu" <wenbin-liu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Mon, 08 Dec 2025 12:55:34 +0000
Message-ID: <468353.c3626830367@nixpkgs.nixlore.dev>
In-Reply-To: <468353@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#issuecomment-3626830367
X-GitHub-Login: wenbin-liu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * https://github.com/haiwen/seadrive-gui recommends using the same version of seafile-fuse and seafile-gui [1](#user-content-fn-1-6ce4b4bd834c9d5569044b9ec6f39b7a). Is this very important? I'm not sure whether this needs to be handled well.

I think seafile guys suggesting this is to avoid maintaining multiple versions of dependency. Since seadrive-fuse is only used by seadrive-gui, if we could keep both packages to latest, it will be OK.
