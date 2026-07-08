From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: build from source, 1.21.1 -> 1.22.0
Date: Wed, 08 Jul 2026 10:47:48 +0000
Message-ID: <521117.c4914002249@nixpkgs.nixlore.dev>
In-Reply-To: <521117@nixpkgs.nixlore.dev>
References: <521117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521117#issuecomment-4914002249
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any specific action you took when the crash happened? I just reset mailsprings config, resynced it with my mailbox and I was unable to reproduce

```
● run-p24740-i82868.scope - [systemd-run] /home/summit/.nix-profile/bin/mailspring --password-store=gnome-libsecret
     Loaded: loaded (/run/user/1000/systemd/transient/run-p24740-i82868.scope; transient)
  Transient: yes
     Active: active (running) since Wed 2026-07-08 11:25:54 BST; 20min ago
 Invocation: a135116c50954f599a6758f38d91cafa
      Tasks: 37 (limit: 38377)
     Memory: 177.3M (peak: 789.5M)
        CPU: 1min 2.470s
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/run-p24740-i82868.scope
             ├─24743 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/electron --type=zygote --no-zygote-sandbox
             ├─24744 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/electron --type=zygote
             ├─24747 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/electron --type=zygote
             ├─24762 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/chrome_crashpad_handler --monitor-self-annotation=ptype=crashpad-handler --no-rate-limit --database=/home/summit/.config/Mailspring/Crashpad "--url=https://id.getmailspring.com/report-crash?ver=1.22.0&platform=linux" --annotation=_companyName=Mailspring --annotation=_productName=Mailspring --annotation=_version=1.22.0 "--annotation=lsb-release=NixOS 26.11 (Zokor)" --annotation=plat=Linux --annotation=prod=Electron --annotation=ver=41.9.1 --initial-client-fd=42 --shared-client-connection
             ├─24782 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/electron --type=zygote --no-zygote-sandbox
             ├─24785 /proc/self/exe --type=utility --utility-sub-type=network.mojom.NetworkService --lang=en-US --service-sandbox-type=none --render-node-override=/dev/dri/renderD128 --crashpad-handler-pid=24762 --enable-crash-reporter=f9a992c7-7a3e-4255-a6e6-6edc74567dbf,no_channel --user-data-dir=/home/summit/.config/Mailspring --secure-schemes=mailspring --cors-schemes=mailspring --fetch-schemes=mailspring --shared-files=v8_context_snapshot_data:100 --field-trial-handle=3,i,6012752832884501356,3267272911706284255,262144 --enable-features=PdfUseShowSaveFilePicker --disable-features=DropInputEventsWhilePaintHolding,LocalNetworkAccessChecks,ScreenAIOCREnabled,SpareRendererForSitePerProcess,TraceSiteInstanceGetProcessCreation --variations-seed-version --pseudonymization-salt-handle=7,i,1446699128419808718,2382489718278235821,4 --trace-process-track-uuid=3190708989122997041
             └─24840 /nix/store/ldnv80k4ad4y3j8y2075djdghjhwz7k8-electron-unwrapped-41.9.1/libexec/electron/electron --type=zygote --no-zygote-sandbox
```
