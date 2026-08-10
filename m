From: "sudoer777" <sudoer777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: killed due to invalid signature (aarch64-darwin, macOS 27 Beta 4)
Date: Mon, 10 Aug 2026 15:49:54 +0000
Message-ID: <550300.c5242608912@nixpkgs.nixlore.dev>
In-Reply-To: <550300@nixpkgs.nixlore.dev>
References: <550300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550300#issuecomment-5242608912
X-GitHub-Login: sudoer777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for OpenCode desktop, it builds now too, but I get the output:

```
[0810/094847.988053:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[0810/094847.988493:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094848.318616:ERROR:content/browser/gpu/gpu_process_host.cc:998] GPU process exited unexpectedly: exit_code=5
[0810/094848.375005:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094848.670382:ERROR:content/browser/network_service_instance_impl.cc:703] Network service crashed or was terminated, restarting service.
[0810/094848.726450:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094849.014632:ERROR:content/browser/gpu/gpu_process_host.cc:998] GPU process exited unexpectedly: exit_code=5
[0810/094849.071724:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094849.363215:ERROR:content/browser/network_service_instance_impl.cc:703] Network service crashed or was terminated, restarting service.
[0810/094849.418633:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094849.726927:ERROR:content/browser/gpu/gpu_process_host.cc:998] GPU process exited unexpectedly: exit_code=5
[0810/094849.782808:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094850.110934:ERROR:content/browser/network_service_instance_impl.cc:703] Network service crashed or was terminated, restarting service.
[0810/094850.208344:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094850.564512:ERROR:content/browser/gpu/gpu_process_host.cc:998] GPU process exited unexpectedly: exit_code=5
[0810/094850.648120:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094850.944171:ERROR:content/browser/network_service_instance_impl.cc:703] Network service crashed or was terminated, restarting service.
[0810/094851.002383:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094851.276575:ERROR:content/browser/gpu/gpu_process_host.cc:998] GPU process exited unexpectedly: exit_code=5
[0810/094851.332075:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094851.599356:ERROR:content/browser/network_service_instance_impl.cc:703] Network service crashed or was terminated, restarting service.
[0810/094851.653460:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[38731:0810/094851.926596:ERROR:content/browser/gpu/gpu_process_host.cc:998] GPU process exited unexpectedly: exit_code=5
[38731:0810/094851.926619:FATAL:content/browser/gpu/gpu_data_manager_impl_private.cc:418] GPU process isn't usable. Goodbye.
```

But that seems like a different issue.

EDIT: Nvmd I had to run `bash -c 'open /nix/store/84lkviihd9swa0kjv9cwv0j7lqh3whv1-opencode-desktop-1.18.16/Applications/OpenCode.app'`
