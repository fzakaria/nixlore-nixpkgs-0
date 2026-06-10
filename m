From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Wed, 10 Jun 2026 13:30:07 +0000
Message-ID: <504200.rc3388697872@nixpkgs.nixlore.dev>
In-Reply-To: <504200.rc3384342081@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.rc3384342081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3388697872
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
> @@ -0,0 +1,31 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("bulwark")
> +    machine.wait_for_open_port(3000)
> +
> +    expected_config = '{"appName":"Webmail","jmapServerUrl":"","oauthEnabled":false,"oauthOnly":false,"oauthClientId":"","oauthIssuerUrl":"","rememberMeEnabled":false,"settingsSyncEnabled":false,"stalwartFeaturesEnabled":true,"devMode":false,"faviconUrl":"/branding/Bulwark_Favicon.svg","appLogoLightUrl":"/branding/Bulwark_Logo_Color.svg","appLogoDarkUrl":"/branding/Bulwark_Logo_White.svg","loginLogoLightUrl":"/branding/Bulwark_Logo_Color.svg","loginLogoDarkUrl":"/branding/Bulwark_Logo_White.svg","loginCompanyName":"","loginImprintUrl":"","loginPrivacyPolicyUrl":"","loginWebsiteUrl":"","demoMode":false,"allowCustomJmapEndpoint":true,"autoSsoEnabled":false,"embeddedMode":false,"parentOrigin":""}'

I now check the health endpoint
