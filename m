From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntrally: fix mygui build with gcc 16
Date: Tue, 24 Nov 2026 02:43:04 +0000
Message-ID: <592358.r6032891251@nixpkgs.nixlore.dev>
In-Reply-To: <592358@nixpkgs.nixlore.dev>
References: <592358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592358#pullrequestreview-6032891251
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Segfault on launch, but it's probably preexisting. It at least builds now.

```
C::# Init MyGui
* Initialise: RenderManager
RenderManager successfully initialized
* Initialise: DataManager
DataManager successfully initialized
* Initialise: Gui
* MyGUI version 3.2.3
* Initialise: ResourceManager
ResourceManager successfully initialized
* Initialise: LayerManager
LayerManager successfully initialized
* Initialise: WidgetManager
[1]    3498315 segmentation fault  stuntrally3
```

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
