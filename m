From: "SandroHc" <SandroHc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 26.9 -> 26.11
Date: Sun, 29 Nov 2026 10:28:36 +0000
Message-ID: <594886.c7254459405@nixpkgs.nixlore.dev>
In-Reply-To: <594886@nixpkgs.nixlore.dev>
References: <594886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594886#issuecomment-7254459405
X-GitHub-Login: SandroHc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on a Quest 3 with no issues!

  Run log
```sh
$ nix build .#wivrn --print-out-paths
/nix/store/y7vmk6wihv3km15gp84kzbskqni20g4j-wivrn-26.11

$ /nix/store/y7vmk6wihv3km15gp84kzbskqni20g4j-wivrn-26.11/bin/wivrn-server 
WiVRn 26.11 starting
For Steam games, set command to PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 %command%
Service published: kurisu
Client connected
Server started, PID 143800
 INFO [ipc_server_main_common] WiVRn 'v26.11' starting up...
Setting the OpenVR compatibility library to /nix/store/sp6ghin11ljj9a0kp48hhkxvnx2k82zc-xrizer-0.6/lib/xrizer
Launching "wayvr"
 INFO [vk_bundle] Vulkan instance created:
	GPU: AMD Radeon RX 7900 XTX (RADV NAVI31)
	queue families: 1 3 1 (main, encode, transfer)

 INFO [comp_vulkan_formats_log] Supported formats:
	VK_FORMAT_R16G16B16A16_UNORM: true
	VK_FORMAT_R16G16B16A16_SFLOAT: true
	VK_FORMAT_R16G16B16_UNORM: false
	VK_FORMAT_R16G16B16_SFLOAT: false
	VK_FORMAT_R8G8B8A8_SRGB: true
	VK_FORMAT_B8G8R8A8_SRGB: true
	VK_FORMAT_R8G8B8_SRGB: false
	VK_FORMAT_R8G8B8A8_UNORM: true
	VK_FORMAT_B8G8R8A8_UNORM: true
	VK_FORMAT_R8G8B8_UNORM: false
	VK_FORMAT_B8G8R8_UNORM: false
	VK_FORMAT_R5G6B5_UNORM_PACK16: true
	VK_FORMAT_R32_SFLOAT: true
	VK_FORMAT_D32_SFLOAT: true
	VK_FORMAT_D16_UNORM: true
	VK_FORMAT_X8_D24_UNORM_PACK32: false
	VK_FORMAT_D24_UNORM_S8_UINT: false
	VK_FORMAT_D32_SFLOAT_S8_UINT: true
	VK_FORMAT_S8_UINT: true
 INFO [print_encoders] Encoder configuration:
	* vulkan (h265 10-bit)
	  size: 1088x1088
	  bitrate: 49.3Mbit/s
	* vulkan (h265 10-bit)
	  size: 1088x1088
	  bitrate: 49.3Mbit/s
	* vulkan (h265 10-bit)
	  size: 1088x544
	  bitrate: 1.2Mbit/s
 INFO [pipewire_device] pipewire speaker stream created (quantum: 240 frames, 5.00 ms)
 INFO [mic_state_changed] Microphone state changed from PW_STREAM_STATE_UNCONNECTED to PW_STREAM_STATE_CONNECTING
 INFO [pipewire_device] pipewire microphone stream created (quantum: 240 frames, 5.00 ms)
 WARN [check_socket_path] path not found: /run/user/1000/SlimeVRRpc
 WARN [check_socket_path] path not found: /run/user/1000/.flatpak/dev.slimevr.SlimeVR/xdg-run/SlimeVRRpc
 WARN [check_socket_path] path not found: /home/sandro/.local/share/dev.slimevr.SlimeVR/SlimeVRRpc
ERROR [solarxr_ipc_socket_find] failed to resolve socket path
 WARN [u_linux_try_to_set_realtime_priority_on_thread] Could not raise priority for thread 'Multi Client Module'
 INFO [mic_state_changed] Microphone state changed from PW_STREAM_STATE_CONNECTING to PW_STREAM_STATE_PAUSED
 INFO [operator()] Session state changed: XR_SESSION_STATE_FOCUSED
 INFO [client_connected] Client 1 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 1
	application_name: 'wayvr'
	pid: 143801
	extensions:
		ext_hand_tracking_enabled: false
		ext_hand_tracking_data_source_enabled: false
		ext_eye_gaze_interaction_enabled: true
		ext_future_enabled: false
		ext_hand_interaction_enabled: true
		htc_facial_tracking_enabled: false
		fb_body_tracking_enabled: false
		meta_body_tracking_full_body_enabled: false
		meta_body_tracking_calibration_enabled: false
		meta_body_tracking_fidelity_enabled: false
		fb_face_tracking2_enabled: false
		android_face_tracking_enabled: false
 INFO [operator()] Updating interaction profiles: from 
	XRT_DEVICE_TOUCH_CONTROLLER (left)  to XRT_DEVICE_TOUCH_PLUS_CONTROLLER
	XRT_DEVICE_TOUCH_CONTROLLER (right) to XRT_DEVICE_TOUCH_PLUS_CONTROLLER

 INFO [client_connected] Client 2 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 2
	application_name: 'libmonado'
	pid: 143801
	extensions:
		ext_hand_tracking_enabled: false
		ext_hand_tracking_data_source_enabled: false
		ext_eye_gaze_interaction_enabled: false
		ext_future_enabled: false
		ext_hand_interaction_enabled: false
		htc_facial_tracking_enabled: false
		fb_body_tracking_enabled: false
		meta_body_tracking_full_body_enabled: false
		meta_body_tracking_calibration_enabled: false
		meta_body_tracking_fidelity_enabled: false
		fb_face_tracking2_enabled: false
		android_face_tracking_enabled: false
 INFO [update_session_state_locked] Started native session, 1 active app session(s).
 INFO [operator()] Session state changed: XR_SESSION_STATE_VISIBLE
 INFO [operator()] Session state changed: XR_SESSION_STATE_VISIBLE
 INFO [operator()] Session state changed: XR_SESSION_STATE_VISIBLE
Launching "steam" "steam://launch/2981220/VR"
 INFO [operator()] Session state changed: XR_SESSION_STATE_FOCUSED
 INFO [client_connected] Client 3 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 3
	application_name: 'steam'
	pid: 144781
	extensions:
		ext_hand_tracking_enabled: true
		ext_hand_tracking_data_source_enabled: false
		ext_eye_gaze_interaction_enabled: false
		ext_future_enabled: false
		ext_hand_interaction_enabled: false
		htc_facial_tracking_enabled: false
		fb_body_tracking_enabled: false
		meta_body_tracking_full_body_enabled: false
		meta_body_tracking_calibration_enabled: false
		meta_body_tracking_fidelity_enabled: false
		fb_face_tracking2_enabled: false
		android_face_tracking_enabled: false
 INFO [client_disconnected] Client 3 disconnected
 INFO [client_connected] Client 4 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 4
	application_name: 'wineopenxr test instance'
	pid: 144781
	extensions:
		ext_hand_tracking_enabled: false
		ext_hand_tracking_data_source_enabled: false
		ext_eye_gaze_interaction_enabled: false
		ext_future_enabled: false
		ext_hand_interaction_enabled: false
		htc_facial_tracking_enabled: false
		fb_body_tracking_enabled: false
		meta_body_tracking_full_body_enabled: false
		meta_body_tracking_calibration_enabled: false
		meta_body_tracking_fidelity_enabled: false
		fb_face_tracking2_enabled: false
		android_face_tracking_enabled: false
 INFO [client_disconnected] Client 4 disconnected
 INFO [client_connected] Client 5 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 5
	application_name: 'Unity Application'
	pid: 144932
	extensions:
		ext_hand_tracking_enabled: false
		ext_hand_tracking_data_source_enabled: false
		ext_eye_gaze_interaction_enabled: false
		ext_future_enabled: false
		ext_hand_interaction_enabled: false
		htc_facial_tracking_enabled: false
		fb_body_tracking_enabled: false
		meta_body_tracking_full_body_enabled: false
		meta_body_tracking_calibration_enabled: false
		meta_body_tracking_fidelity_enabled: false
		fb_face_tracking2_enabled: false
		android_face_tracking_enabled: false
 INFO [client_disconnected] Client 5 disconnected
 INFO [client_connected] Client 6 connected
 INFO [ipc_handle_instance_describe_client] Client info:
	id: 6
	application_name: 'Forefront'
	pid: 144932
	extensions:
		ext_hand_tracking_enabled: false
		ext_hand_tracking_data_source_enabled: false
		ext_eye_gaze_interaction_enabled: false
		ext_future_enabled: false
		ext_hand_interaction_enabled: false
		htc_facial_tracking_enabled: false
		fb_body_tracking_enabled: false
		meta_body_tracking_full_body_enabled: false
		meta_body_tracking_calibration_enabled: false
		meta_body_tracking_fidelity_enabled: false
		fb_face_tracking2_enabled: false
		android_face_tracking_enabled: false
 INFO [mic_state_changed] Microphone state changed from PW_STREAM_STATE_PAUSED to PW_STREAM_STATE_STREAMING
 INFO [mic_state_changed] Microphone state changed from PW_STREAM_STATE_STREAMING to PW_STREAM_STATE_PAUSED
 INFO [mic_state_changed] Microphone state changed from PW_STREAM_STATE_PAUSED to PW_STREAM_STATE_STREAMING
 INFO [operator()] recentering requested
 INFO [operator()] Updating interaction profiles: from 
	XRT_DEVICE_TOUCH_PLUS_CONTROLLER (left)  to XRT_DEVICE_INVALID
	XRT_DEVICE_TOUCH_PLUS_CONTROLLER (right) to XRT_DEVICE_INVALID

 INFO [operator()] Updating interaction profiles: from 
	XRT_DEVICE_INVALID (left)  to XRT_DEVICE_EXT_HAND_INTERACTION
	XRT_DEVICE_INVALID (right) to XRT_DEVICE_EXT_HAND_INTERACTION

 INFO [operator()] Updating interaction profiles: from 
	XRT_DEVICE_EXT_HAND_INTERACTION (left)  to XRT_DEVICE_TOUCH_PLUS_CONTROLLER
	XRT_DEVICE_EXT_HAND_INTERACTION (right) to XRT_DEVICE_TOUCH_PLUS_CONTROLLER

 WARN [transfer_layers_locked] Session is visible but not active.
 INFO [client_disconnected] Client 6 disconnected
 INFO [operator()] Updating interaction profiles: from 
	XRT_DEVICE_TOUCH_PLUS_CONTROLLER (left)  to XRT_DEVICE_INVALID
	XRT_DEVICE_TOUCH_PLUS_CONTROLLER (right) to XRT_DEVICE_INVALID

 INFO [operator()] Updating interaction profiles: from 
	XRT_DEVICE_INVALID (left)  to XRT_DEVICE_EXT_HAND_INTERACTION
	XRT_DEVICE_INVALID (right) to XRT_DEVICE_EXT_HAND_INTERACTION

 INFO [operator()] Session state changed: XR_SESSION_STATE_VISIBLE
 INFO [operator()] Session state changed: XR_SESSION_STATE_SYNCHRONIZED
 INFO [operator()] Session state changed: XR_SESSION_STATE_STOPPING
 INFO [operator()] Session state changed: XR_SESSION_STATE_IDLE
 INFO [operator()] recentering requested
 WARN [operator()] failed to recenter local spaces
```
