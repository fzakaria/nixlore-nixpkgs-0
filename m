From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.mitsubishi_wf_rac: init at 2024.12
Date: Sun, 14 Jun 2026 23:11:58 +0000
Message-ID: <440899.rc3410410481@nixpkgs.nixlore.dev>
In-Reply-To: <440899.patch.33a637d2342b@nixpkgs.nixlore.dev>
References: <440899@nixpkgs.nixlore.dev> <440899.patch.33a637d2342b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440899#discussion_r3410410481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/mitsubishi_wf_rac/package.nix b/pkgs/servers/home-assistant/custom-components/mitsubishi_wf_rac/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Home Assistant custom component for Mitsubishi WF-RAC air conditioning units";
> +    homepage = "https://github.com/jeatheak/Mitsubishi-WF-RAC-Integration";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ graham33 ];

```suggestion
  meta = {
    description = "Home Assistant custom component for Mitsubishi WF-RAC air conditioning units";
    homepage = "https://github.com/jeatheak/Mitsubishi-WF-RAC-Integration";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ graham33 ];
```
