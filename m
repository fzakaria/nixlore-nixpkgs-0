From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sat, 20 Jun 2026 12:51:10 +0000
Message-ID: <533592.r4537541513@nixpkgs.nixlore.dev>
In-Reply-To: <533592@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#pullrequestreview-4537541513
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux.
Built successfully and ran gopher64 with a local ROM.
Verified GUI launch, gameplay, keyboard input, saves, and Wayland mode.
```
❯ WINIT_UNIX_BACKEND=wayland SDL_VIDEODRIVER=wayland ./result/bin/gopher64 "/run/media/diffumist/WD Black/ROM/The Legend of Zelda Ocarina of Time (JC).n64"
[INFO]: Targeting VK_KHR_present_wait latency to 1 frames.
[INFO]: Layer count: 6
[INFO]: Found layer: VK_LAYER_MESA_anti_lag.
[INFO]: Found layer: VK_LAYER_MESA_device_select.
[INFO]: Found layer: VK_LAYER_INTEL_nullhw.
[INFO]: Found layer: VK_LAYER_MESA_overlay.
[INFO]: Found layer: VK_LAYER_MESA_screenshot.
[INFO]: Found layer: VK_LAYER_MESA_vram_report_limit.
[INFO]: Enabling instance extension: VK_KHR_surface.
[INFO]: Enabling instance extension: VK_KHR_wayland_surface.
[INFO]: Enabling instance extension: VK_EXT_debug_utils.
[INFO]: Enabling instance extension: VK_KHR_get_surface_capabilities2.
[INFO]: Enabling instance extension: VK_EXT_swapchain_colorspace.
[INFO]: Enabling instance extension: VK_EXT_surface_maintenance1.
[INFO]: Found Vulkan GPU: AMD Radeon 780M Graphics (RADV PHOENIX)
[INFO]:     API: 1.4.348
[INFO]:     Driver: 26.1.2
[INFO]: Found Vulkan GPU: llvmpipe (LLVM 21.1.8, 256 bits)
[INFO]:     API: 1.4.348
[INFO]:     Driver: 26.1.2
[INFO]: Using Vulkan GPU: AMD Radeon 780M Graphics (RADV PHOENIX)
[INFO]: Enabling device extension: VK_KHR_swapchain.
[INFO]: Enabling device extension: VK_KHR_external_semaphore_fd.
[INFO]: Enabling device extension: VK_KHR_external_memory_fd.
[INFO]: Enabling device extension: VK_EXT_calibrated_timestamps.
[INFO]: Enabling device extension: VK_EXT_conservative_rasterization.
[INFO]: Enabling device extension: VK_NV_compute_shader_derivatives.
[INFO]: Enabling device extension: VK_EXT_memory_priority.
[INFO]: Enabling device extension: VK_EXT_memory_budget.
[INFO]: Enabling device extension: VK_EXT_mesh_shader.
[INFO]: Enabling device extension: VK_EXT_index_type_uint8.
[INFO]: Enabling device extension: VK_EXT_external_memory_host.
[INFO]: Enabling device extension: VK_KHR_fragment_shader_barycentric.
[INFO]: Enabling device extension: VK_KHR_push_descriptor.
[INFO]: Enabling device extension: VK_EXT_image_compression_control.
[INFO]: Enabling device extension: VK_KHR_present_id.
[INFO]: Enabling device extension: VK_KHR_present_wait.
[INFO]: Enabling device extension: VK_EXT_swapchain_maintenance1.
[INFO]: Enabling device extension: VK_EXT_hdr_metadata.
[INFO]: Using present mode: 1.
[INFO]: Current transform is enum 0x1.
[INFO]: Supported transform 0x1: IDENTITY_BIT_KHR.
[INFO]: Swapchain current extent: -1 x -1
[INFO]: Targeting 3 swapchain images.
[INFO]: Created swapchain 640 x 480 (fmt: 64, transform: 1).
[INFO]: Got 4 swapchain images.
[WARN]: Current open-source AMD drivers are known to be slightly faster without 8/16-bit integer arithmetic.
[INFO]: Using present mode: 1.
[INFO]: Current transform is enum 0x1.
[INFO]: Supported transform 0x1: IDENTITY_BIT_KHR.
[INFO]: Swapchain current extent: -1 x -1
[INFO]: Targeting 3 swapchain images.
[INFO]: Created swapchain 1272 x 1354 (fmt: 64, transform: 1).
[INFO]: Got 4 swapchain images.
[WARN]: Swapchain suboptimal.
[INFO]: Using present mode: 1.
[INFO]: Current transform is enum 0x1.
[INFO]: Supported transform 0x1: IDENTITY_BIT_KHR.
[INFO]: Swapchain current extent: -1 x -1
[INFO]: Targeting 3 swapchain images.
[INFO]: Created swapchain 1272 x 1354 (fmt: 64, transform: 1).
[INFO]: Got 4 swapchain images.                                                                                                      [WARN]: Stalled compile (compute, ad953f279b938aa5): thread 0 - 59364.633 us (mode: fail-on-compile-required, success: yes).
[WARN]: Stalled compile (compute, b41ea2fcf38913f4): thread 0 - 46858.896 us (mode: fail-on-compile-required, success: yes).
```

Reviewed-by: Diffumist <Diffumist@users.noreply.github.com>
