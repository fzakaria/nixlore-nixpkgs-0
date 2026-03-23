From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-dashboards: init at 3.8.0
Date: Mon, 23 Mar 2026 16:18:47 +0000
Message-ID: <496303.c4111878438@nixpkgs.nixlore.dev>
In-Reply-To: <496303@nixpkgs.nixlore.dev>
References: <496303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496303#issuecomment-4111878438
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: On restart the service fails with `line 12: /var/lib/opensearch-dashboards/opensearch_dashboards.yml: Permission denied`
> 
> requiring a `sudo rm /var/lib/opensearch-dashboards/opensearch_dashboards.yml` every time the service restarts as it tries to create the file every time.
> 
> This is likely due to the `DynamicUser` setting in the service file? https://github.com/NixOS/nixpkgs/pull/496303/changes#diff-ca0cf9e8d21b4f7e0038291c6de27112d6654d893fd6829e4574f7275d51fee6R94

It should be fixed now, can you test again, @IdrisTheDragon?
