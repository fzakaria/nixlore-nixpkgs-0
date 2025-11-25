From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.georss-client: 0.18 -> 0.19
Date: Tue, 25 Nov 2025 21:27:34 +0000
Message-ID: <463829.c3577656947@nixpkgs.nixlore.dev>
In-Reply-To: <463829@nixpkgs.nixlore.dev>
References: <463829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463829#issuecomment-3577656947
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To summarize the situation:
> 
> * [49b7b03](https://github.com/NixOS/nixpkgs/commit/49b7b034ab9e96432f580a93fddc5654d43a92c2) introduced the override of xmltodict for home-assistant (pin xmltodict to 0.15.1).
> * georss-client introduced xmltodict 1.0.2 compatibility with version 0.19.
> * aio-georss-client on the other hand didn't migrate yet.
>   
>   * [Test failure with xmltodict 1.0.2 exxamalte/python-aio-georss-client#63](https://github.com/exxamalte/python-aio-georss-client/issues/63)
>   * https://github.com/exxamalte/python-aio-georss-client/actions/runs/19655402210/job/56290843142
> * georss-client is required (among others) by the `geo_rss_events` home-assistant component via georss-generic-client.
> * aio-georss-client is required by the `gdacs` home-assistant component via aio-georss-gdacs.
> * The override of xmltodict applies to the whole home-assistant ecosystem.

Thank you. Resolution will be delayed a day or more as my linux box is down for repairs.
